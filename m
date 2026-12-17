Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515096;
	b=JZi3OR3cjbkmPnU3mfTczO2JvCNQudGV5zTkzmP5tA+5xjmNZZfMfA6EyVIOlwkXqvdg
	 r2DbLYLjPQTSSnh3FwpCgOSlorN1h6T3Vo5UDyCtJoRWL45zy+vau+H2wT0yyxcJjH369
	 yczULaiblQKsHLvSevu1EskR9nGyXwyFISO/3Ba+xUqmsfYMpbk3hXlW7gbU8pv61LLv3
	 DeZamTwaP4DGSb22EbRLsbCV/EOnica05wE2shoPIKoZjT8iWxxZAbVjZWsnk8Vuh+9vp
	 lQfdiCyr83KdQh73ox22yWztfH2d+zpaRU31zme9+0NYlJy227rdSIhvWBtsbgDNvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JOGNGKHx49Xp476KNMzi9+onT3KPJh71r+8xQqAssKM=;
	b=cucv1gFyRAFiSYi2UQhy9Nv5heto4IirgAGaVbf2YLTUSXxiPcLSY38T4KbHv8IckfQA
	 UVHbDhGvOQqgCVO7y9uKh0NH+HFXcwjpPCjpc35gadBMca8P4xECsYrbYPGWbYA/S9hzS
	 Af56E7DUFbIRdVF1N5lA14Rpj4gAR/bb3zG2b5K6OaWhFYcWiqK+ghJTntwGj4eUhVkTG
	 0oMxFW1GUold59u3A1OKbylqIGWoxnuXRKD1L8arFc90WhQDv9FhrAaHT4XNOzSzrQ7Ws
	 bk0Pdpm1zfA4HbCMy0NAXgUvMhRHKpZQGMbvm4WUtA/G53pwQvBpyYVfw6YrLbtnCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwL7h9tA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThLyZKt3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4983606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwL7h9tA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThLyZKt3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQRGg2912904
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JOGNGKHx49Xp476KNMzi9+on
	T3KPJh71r+8xQqAssKM=; b=hwL7h9tAL/PVRgDeuMyMumJzg46X/wG5bll++nNd
	tr12jH97JXEn5FSfNLK0I3VrsRrZUaj07Ev1zgWnLhLltB3FvzWU8NmfTbkPVzty
	M3DDPMWRGXC4fKZOl6Jk9VJ4YwqavxUlSTQoMGzb9Wt+dNR9P+ZSrYfEOXHLFiNh
	+L+N8wJMZb+1m1s3RY88YsxDmwrY8LR+q6/iJSAnjzn6LMQbf/qrhRfTJ0lXzI1w
	kloBu6nHSfVVW9XlCxRZBLlFGJxoUN1lDa66B3Z8Bt2yepEJ/HSpsN80iCXZGM8q
	krrpnBalr7mRAP3STY1JKbyxkYAgXVJCXaWZq1ymV5hxgQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmget-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:44:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so132419885a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515094; x=1798119894; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JOGNGKHx49Xp476KNMzi9+onT3KPJh71r+8xQqAssKM=;
        b=ThLyZKt3HjG7vy+Y5VMwemeahTsqLfZRRrrmLLSELc2JIN9TDqs9K+cxSpahlj5cBD
         dO6F00923khx4yg/s3I/8rm9PW+Xwq4skobp3tGP9xlnmB9CwApNNqBGAFn6DSjFQgaN
         eLtxWOTSfkQt/qmFpYJTwiD/Ru2p8JDVdBjHZPi5V4hELn+pV6jDLE/BDu/KZmHbhBor
         ZW1LxQY8RHGHdBmPZZYWfPoIK5byBD34FGp1j/EYWhfujKfjoPnpRYzDloAe1xcxImqJ
         H/vSlNVP7UWxPt/jxIqq2nFnZwbj9Lov3OkR1HU3VE0UQZI7zZ/oRSx97Zikm/uo/HGm
         LZ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515094; x=1798119894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOGNGKHx49Xp476KNMzi9+onT3KPJh71r+8xQqAssKM=;
        b=gS6p2vvKWJHAlmvBVgsNM8ZPTHVA9pvR8JHKNIromhQ+7yD3bMUt4vtGAEuo3sh0Bx
         BqEF0OppYEa+AgTxh+jA2+eIK2Qc6DEg9FMCk4kBREeajZwtAxzAkX53Dqi7ZJi8f10t
         gDmvAPf0J+ctbIuqvY57gznq6ZLyXlVSOgjTtPxNmlueAiMVAjE4IFhFzBTVX05oKWN1
         8II11bivAyV0dlGx2scu3a+mYeZ3b5cCBDbwDwwevAnkETg/UnE4yc55gIRfhG+vOK29
         2xZQz/PNDMiCbWq2gZatOwomeTpszPU+XBOhKus55+CPXHTM2+Z5a8C72yh0kIswiUTu
         qixA==
X-Forwarded-Encrypted: i=1; AL+hErHtB7k1qGYnxuPPJ4w7f8l5m2j2QG0y133vkzfAQOSToiopxHeIUz1+RtvY71F4rX85CdKEOJ3qf0+l@vger.kernel.org
X-Gm-Message-State: AB4q+uGqv+qlCVveBFfhnZhLneOFLpGz6fkB+xMpZCbkGWGDRlFq+lDy
	IsUjI145bNnyJMb/Uyg4IqI0GDhi0YjtSNbn2UgdDSDXBS3jcSBc6JILfccSpjyqnKGE+DyQDG7
	zwnwEW4Hl4Z1h5OhBXjkruf1ox+a2x3TSqJbniHsH9g1aTmcO11IPiAn0CoAyi24J
X-Gm-Gg: AZFdTZeZjIuTpIuoMX9jWAHkSUd9EEHawTX4i/5ZubzoriKuCmfBhI6l86OTN2QP+Jq
	0+A7AgwmE7ZmuzQZ9OTe30gVrDrPY3mxGztSPB6nPHKfSwcVIqPVbacWef7/vEuWjSYLPG7y50f
	OSmDuiGiNt63+hNytAW07du0MY7MkUVALcM9lPuojj6ebNS8pp1jIJOX+K6aThP61LJVmxLaZeW
	86JlZd0xEHNbMnW0BLF3dbVLthWWTGaBI//l2Y2vgl+gihRckyTeWisfXdHu71uwLD90FOvmGN9
	wdh8n8fccaQid6Mv5ucXi0QC3K8TGL6/4AK0flCqFI71TgjXYJ/x5Ovk1co1goCC8fI6rFd4MIv
	2g3uf7QYij1vOY3nqK5+aUDJVg/xxZ9VbiLTeeM7fcdXrIOyVeE2fCLqqYiYpJS8RsT2hDz2q4l
	hv
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr313513985a.61.1797515093577;
        Thu, 17 Dec 2026 05:44:53 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr313501485a.61.1797515092766;
        Thu, 17 Dec 2026 05:44:52 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm91363995e9.3.2026.12.17.05.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:44:51 -0800 (PST)
Date: Thu, 17 Dec 2026 15:44:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/12] clk: qcom: gpucc-glymur: Add support for Seca
Message-ID: <jgp24fl4w7zhblv2p2drololpzrvbzd2pummhe4h24zwthudxl@mqmuhf5t7p3v>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-GUID: mhtqhPwrC-znwqCI6ijwBzlSZkJeKh4q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3kvXJFIRHx/C
 g9lGPNYDrIGMYJp8v4ts+tHjbQ7wCbCDANyE6F/gl04Vn1uZmHwlwzFzVQrdKwtD+Cqgm8BYGX3
 mQyX9ksUVVo3v5sT0DYnmqcNQgjqlCs=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23e756 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qr6-uHiU-5DLEAiY2ZgA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX862pMrX1UmoJ
 C7JKzDrZ/wfK1jfsLTt+yZama59QJqj+npzG9gB5LlF0BBm/sn+zMa+8EqCkNRq2XcOvu5aav5c
 QuYXxil5llPGnjFGrQhbBC97noZMj4B9UlqXCvu1zSQlUMXfsj3sGus8fohicXCYTZD7yr7p65w
 OQTf/lvxy9HyOMDhW4MejEJT+eJOgtMelNB7UM9qnfBSV1BWf2HfTW7R+rqJvs6h6XA65UFZYly
 PHIJj4qKXyJa1BcxF/BNsmHsKwh6/CshRLzg8G6uzpdJ9hzMUmxMDEYeQjn9fQHXGQag9XJGocU
 uhEUCClLNEVQYaGQYb1hdV/uXw1jvW+bPL58Iuqt1p36MY1MUGDG0qN3MO/Mpw4Ksn9AntIpECP
 WVBfxWPAQVMVW3+hUC5DbNFI4jZss3X7Hl1zfnD4fjmm6DmwH7nc0us0VBbRZs61QzwFDE3VLjj
 0Ey2U7S16Jcycl2i9Iw==
X-Proofpoint-ORIG-GUID: mhtqhPwrC-znwqCI6ijwBzlSZkJeKh4q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:08, Taniya Das wrote:
> The graphics clock controller on the Qualcomm Seca SoC is register and
> topology compatible with the Glymur graphics clock controller, differing
> only in the GPU_CC PLL (a Lucid OLE PLL running at 1050 MHz) and the GMU
> and HUB RCG frequency plans. Teach the Glymur driver to also drive it,
> applying these differences at probe time based on the compatible string.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        | 11 ++++++++++
>  drivers/clk/qcom/gpucc-glymur.c | 47 +++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 58 insertions(+)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0db68115a9ff45f4818be10693f5d53a71363ffb..b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,6 +363,17 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> +config CLK_SECA_VIDEOCC
> +	tristate "Seca VIDEO Clock Controller"
> +	depends on ARM64 || COMPILE_TEST
> +	select CLK_GLYMUR_VIDEOCC
> +	default m if ARCH_QCOM
> +	help
> +	  Support for the video clock controller on Qualcomm Seca
> +	  devices.
> +	  Say Y if you want to support video devices and functionality such as
> +	  video encode/decode.
> +

VIDEOCC ? This probably belongs in some other patch.

>  config CLK_SHIKRA_GCC
>  	tristate "Shikra Global Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
> diff --git a/drivers/clk/qcom/gpucc-glymur.c b/drivers/clk/qcom/gpucc-glymur.c
> index cac51de20b2950733d6d48ceb14e60d6181665ab..de44626266a7fd3d72c8e7153222da92a4e519b7 100644
> --- a/drivers/clk/qcom/gpucc-glymur.c
> +++ b/drivers/clk/qcom/gpucc-glymur.c
> @@ -592,14 +592,61 @@ static const struct qcom_cc_desc gpu_cc_glymur_desc = {
>  	.driver_data = &gpu_cc_glymur_driver_data,
>  };
>  
> +static const struct pll_vco lucid_ole_vco[] = {
> +	{ 249600000, 2300000000, 0 },
> +};
> +
> +/* 1050.0 MHz Configuration */
> +static const struct alpha_pll_config gpu_cc_pll0_seca_config = {
> +	.l = 0x36,
> +	.alpha = 0xb000,
> +	.config_ctl_val = 0x20485699,
> +	.config_ctl_hi_val = 0x00182261,
> +	.config_ctl_hi1_val = 0x82aa299c,
> +	.test_ctl_val = 0x00000000,
> +	.test_ctl_hi_val = 0x00000003,
> +	.test_ctl_hi1_val = 0x00009000,
> +	.test_ctl_hi2_val = 0x00000034,
> +	.user_ctl_val = 0x00000400,
> +	.user_ctl_hi_val = 0x00400005,
> +};
> +
> +static const struct freq_tbl ftbl_gpu_cc_gmu_clk_src_seca[] = {
> +	F(19200000, P_BI_TCXO, 1, 0, 0),
> +	F(525000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
> +	F(625000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
> +	F(750000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
> +	{ }
> +};
> +
> +static const struct freq_tbl ftbl_gpu_cc_hub_clk_src_seca[] = {
> +	F(300000000, P_GPLL0_OUT_MAIN, 2, 0, 0),
> +	F(400000000, P_GPLL0_OUT_MAIN, 1.5, 0, 0),
> +	{ }
> +};
> +
>  static const struct of_device_id gpu_cc_glymur_match_table[] = {
>  	{ .compatible = "qcom,glymur-gpucc" },
> +	{ .compatible = "qcom,seca-gpucc" },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, gpu_cc_glymur_match_table);
>  
>  static int gpu_cc_glymur_probe(struct platform_device *pdev)
>  {
> +	if (of_device_is_compatible(pdev->dev.of_node, "qcom,seca-gpucc")) {
> +		/* Seca drives PLL0 as a Lucid OLE PLL */
> +		gpu_cc_pll0.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
> +		gpu_cc_pll0.config = &gpu_cc_pll0_seca_config;
> +		gpu_cc_pll0.vco_table = lucid_ole_vco;
> +		gpu_cc_pll0.num_vco = ARRAY_SIZE(lucid_ole_vco);
> +		gpu_cc_pll0_out_even.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
> +
> +		/* Seca uses SoC-specific GMU and HUB frequency plans */
> +		gpu_cc_gmu_clk_src.freq_tbl = ftbl_gpu_cc_gmu_clk_src_seca;
> +		gpu_cc_hub_clk_src.freq_tbl = ftbl_gpu_cc_hub_clk_src_seca;
> +	}
> +
>  	return qcom_cc_probe(pdev, &gpu_cc_glymur_desc);
>  }
>  
> 
> -- 
> 2.34.1
> 
