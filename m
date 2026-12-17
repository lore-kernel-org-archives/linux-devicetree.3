Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496003;
	b=eKA5yMASjYi4iuGf+dzEZq+1+/bQsxJ0M65s7TJo1UnRbLCMM0Mndpmy6lkurEnGafrD
	 tqft1Tft4FCle9WhlqLGKMvoDNeNhj0pI6A32q7t6QfeSg78fy2xKVRTLL3W3o51rnzLE
	 0irF63UsE1HQRMJ9k5bDcDI+Nb5HV1VwoflAmEJR5ukMEvpTT6fhwn2dLyYagNXckp+BR
	 EzIfG4J3s36r1F1U3wkOeRHBxsN41M8kGJzahlmFWSGJ4Ec3MNj5KCGWYDVyxYXM0xutN
	 lzM/e14HDMrAJ71AU19NnA4OuTfUeuCnMt6G5N7HNVfVI9+Z8QjjpxF693jzN3Wyrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
	b=YzIMRPO9Oz7rpcTd6ORLNfri1kMpVWzCrf84uVtcW6yaAlJtIOXLlHT5h4QJqpmphviP
	 2mhKSMF5fmjbvGrEWhrGNnh6pge5dyoC5ZN7FufiY9gIYD+s2EvVfZQIkhW9xNi90iqmI
	 Im836MAhToCyUeBcVXuVjs6aktnw/8JpSRYztNi4f9L9otzEvCdKzixQLVVuYkf8gRkjt
	 Q1b5LePTqYWRp5a9mrLNyWzn2XdNSshVHOlckutxP0u6i4hJAOlxX1HluUTA85tdgsNJ0
	 STjk6Iv4lpQb5MPJrQRURxJOI2HcPP/p+Y49ky6UeKQ1B7RnmRMxFx8wRPGkRBDfpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A17RbW7C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89C1606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A17RbW7C
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTtD508762
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=; b=Ye4UrA3SxiGiAlfT
	vECJbij6JeMTtqTv7WO8TNfWducmR/jnQ5fCFbs0itANRQ80DK9N1rxiqCfVHIoU
	8YvLA0L0ApRxTroebRYz+tUfGRKXQ8iNiOs1YZY4U0G3IR1jLujp5s93ZV3SD5rt
	Y9yeRYbgZP8e7R2QR9aOhPMDrs9S04o4Cc4fHuH+AZIJmEghHIAczVlkEtJcF2h4
	Aee37hSAMaWuM5xg+fv8vd+DOKObvFxKbK3rmgwvW9fhsysPgs9XmbN9QGC7ATKX
	K2iMxFjRNOZAhatAuf5fo5v9kRzDs71dy3E04rhxUFPiKV2Sbwx2MQ1h8gN2Cg8s
	2y8zBA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2ppa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:26:41 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso456550a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496001; x=1798100801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=A17RbW7CGRqnziiBUnkniaTNfIt8CZD7+P40oJ6nS8l6OlyMIyS/f3mHK7Z5H7L9SS
         m9+K8vj6AeDvdrW4EMXvUZiwqkzsu1z4dR51NmREYMPLcpHceT5ruEAIxRk9/qNwu/Uu
         qPts3WM+D1Gi/q79hu68s9dNYjpkcEpSdRc03Etod+xXDVLxEXrHvJC6D/ZesL94MqKy
         hI+xqVyHiHkQmKQTDOeyzFWXrFGhfNMfzWZomdF7NAZKgCSBuwsRSKKRFIMmgGcnAjOc
         UbM97yewGuZUMZ+cyn3vjIapnQrHXlY+cQqrLzjjMzCCQwFmWd5SRPsodsooAfDfYBuL
         ieiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496001; x=1798100801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
        b=NO7AHULgDEsaiV6CKWCKR6D2AJXckhCSysjFbDQW2bbxwA/SjnB1GzzL2nrzn5YIhX
         bQf93dFgV5fKFxQjKMQNgRLUhCbwQ8W2zPW+BuQkgQQbA1ahhGwZSkcP/zrEFDn1Ry26
         9sVpH1HmuU0HqQLsutPZHpvwMADjlNkWZE8TtXSUrPIjvZFy8N+XOXNddJfgtDptQrqN
         QY+qOqkCA19B/n8YfUXRsrc/07IdijMvMkorFI7TA1yhI6VPGXexuBoyqVYrvssRRAf8
         gbJq8B3A7xHWcMGSKyZk0v6ivH2a1Gwnn0WfDaT2TZSoDWpNo3lCuQneHrzFOr2RoR4z
         eRoQ==
X-Forwarded-Encrypted: i=1; AL+hErETztuVVXakNjXS3D8HGA9qUf2MFk3WZe3hhRojyfgiP8mBuqFzhxNdUGdaH03mhnoF6vnJkCCd6lO4@vger.kernel.org
X-Gm-Message-State: AB4q+uG2RwbJFS2FcjbwJy3iLQlAAbgC/mYCxBlb3mgIsjcM8f/y57zq
	1WMVlzEmCowoNo1GO41YYwNbcrNy2cwzGeauPXvAZXyJUzf6ve8vT3w9vzW/CD2KEgxkZQgH7El
	GpKZE19tnCKtunF3TTqwftHfxkxhaEdI0RSqhl4916XueK9lbxSdIwZB4japTDRlt
X-Gm-Gg: AZFdTZdfe9W+3fY8x9Q2bGkRmuBUkyCqBKx7UBbBQY0+7WGsAUhMswt0FClWLVYaoFM
	0a4oSR7oW7gexrrg6BaT0JhAA1rqvk2NFHWpDsx5CDuc3bw/Pi1fAj+sZLZwuojL6+CSS6ADRl1
	QCJZgxBvhVVPqT/CeF1ZgmCm3hQ69EExkoOXAZBZuLdpLq/vyQEIKVAZxahOFl4eAnUsEznK2XQ
	qowuB+GtMWSftgfqXya6ju7Sh50iyA+mlYZXQ60bL7o+HSb/L+FuKO0EZgRvdNfTt9XK4H6gRpm
	8nW6t4xKcQzcNyPXglcLuLABTqouvW2opcZqM5w8cW3lPVqCVwLGQvW7+UvxNZ96IxlAvYMcKTz
	DPFsIGbLcdI+YSV4MpgUEkFOsxV6W76Jtmwc8lCe/S/87/dgaggHFARvqQ2NZy2Uzj6ci9FV8SV
	g2e4rJBMjNfH5L6err1Vp/nd1SJrF1yaRWL2j/ZPh5AMImR+sjtNjC0g==
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483645ad.59.1797496001213;
        Thu, 17 Dec 2026 00:26:41 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f548ca462fmr10483445ad.59.1797496000697;
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm70267365ad.6.2026.12.17.00.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Message-ID: <6935beb0-6004-4e41-9946-8896a21db61b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:35 +0100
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
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253366@kernel.org>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-253366@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: x6wpWjbaecJ-hguJPDGKh1L49TUWuPXZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXwNOI1JDzu6J8
 7GTLNiNYZXsi8RzCE84Z5IQCmV81wzoSEY27Hrvc8URq/Qg9KCoLRVdTeH+eM4TfAahDOQrB32A
 dg35Y3Mk8kCi5NrR/lF2G25S5W6hsLB6yaHqBlhm9xFysCU+gKU+5RXeMfmtEf6/RQPP8nBlzgv
 nMZCrcPxx42bekObKyV9LMtVV+o4bg+4al8ArOVn6x/MNoG/sQTTt1KmoU7TaQ0ZABZFSRRGre6
 L23Tnln4xoHKXq5YiKqyhmlDI3vuZ7r5as8QCNGsyLn3nygv59K7nm07EfRE7KFrH3Emdxw5kcY
 cGNg1HoouXhhjyadwJjOwIe3Yfx25se1o6k+t/sT/v4nQGk4hG3e3B9PnQtKhXzQCVfCKJexada
 Vue2kC2Nl+0yOiwya9KXk0cDc9+eTfCE7LrVXb1VL0bv1T+d74iC7OIdb6dW8Dzu8iJ1UQQDTRW
 Kba750b0kG33z7nx4MQ==
X-Proofpoint-GUID: x6wpWjbaecJ-hguJPDGKh1L49TUWuPXZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5Je6Or7XnGpq
 gIALgQWv6WQV/Fu1Cd6ZhLIvsiSf4FolWDLnT67dsZAri+LZw/U4QIl7heHzCocPPCwLjnhMokX
 SaXS8eZVSAwxtvXnubTeDG/7j67F8EM=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b239cc1 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=wUVXLBlNjAIUu31doAsA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

On 07/12/2026 06:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: eliza: mdss_hdmi_opp_table caps HDMI modes
>   at 300 MHz
> - [Low] arm64: dts: qcom: eliza: misnamed dpu_intf4_out label for
>   INTF_11 HDMI
> --
> 
> commit 2018c36248afd5c5402a7884f9c72af46e52ccb1
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
> 
> This commit adds the HDMI controller and HDMI PHY device nodes to
> eliza.dtsi, connects the DPU output endpoint to the HDMI input, and
> wires the HDMI PHY clock to dispcc.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c02..289212c01c017 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
>>  							remote-endpoint = <&mdss_dp0_in>;
>>  						};
>>  					};
>> -					/* TODO: HDMI */
>> +
>> +					port@3 {
>> +						reg = <3>;
>> +
>> +						dpu_intf4_out: endpoint {
>> +							remote-endpoint = <&mdss_hdmi_in>;
>> +						};
>> +					};
> 
> [Severity: Low]
> Should this label be dpu_intf11_out instead of dpu_intf4_out?
> 
> In drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h, eliza_intf[]

ack

> has no INTF_4 and maps INTF_HDMI to INTF_11, while the sibling mdss_mdp
> output endpoints (dpu_intf1_out, dpu_intf2_out, dpu_intf0_out) follow
> the hardware INTF_<N> numbering.
> 
> This does not affect runtime binding, since the driver matches by
> phandle and INTF_HDMI, but it misidentifies the hardware interface
> block.
> 
> [ ... ]
> 
>> +				mdss_hdmi_opp_table: opp-table {
>> +					compatible = "operating-points-v2";
>> +
>> +					opp-150000000 {
>> +						opp-hz = /bits/ 64 <150000000>;
>> +						required-opps = <&rpmhpd_opp_low_svs_d1>;
>> +					};
>> +
>> +					opp-300000000 {
>> +						opp-hz = /bits/ 64 <300000000>;
>> +						required-opps = <&rpmhpd_opp_svs>;
>> +					};
>> +				};
> 
> [Severity: Medium]
> Does capping mdss_hdmi_opp_table at 300 MHz block all HDMI modes above
> 300 MHz, including 4K@60Hz at 594 MHz?

No, OPP does not block higher frequencies, but indeed we need NOM OPP
level for 600 MHz.

> 
> msm_hdmi_dev_probe() binds this OPP table to the extp clock
> (DISP_CC_MDSS_HDMI_PCLK_CLK).  msm_hdmi_bridge_tmds_char_rate_valid()
> validates the full TMDS rate up to 600 MHz with
> dev_pm_opp_find_freq_ceil() and returns MODE_CLOCK_RANGE on -ERANGE.
> 
> msm_hdmi_clk_prepare() also passes the full pixclock to
> dev_pm_opp_set_rate() while dividing phy_iface by 2.  In
> drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c, HDMI_PLL_MAX_FREQ is 600 MHz
> and mpll_lut[] goes up to 594 MHz, making those modes unreachable.
> 
> Since 150 MHz and 300 MHz match the divided phy_iface rates
> (pixclock / 2), should this table list the full extp rates up to
> 600 MHz instead?
> 


Best regards,
Krzysztof
