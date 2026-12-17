Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514839;
	b=b+IHtWWbYQ2dTXRGKhxmnsoqVAJaD5DjRZDAdNM/W96uTeez6FIQIBFSlhbZCyf/8Sef
	 rIchqFG9X0mPZOjzBPg4A8H3g3yM0znQcgAf2oFgq2nu/QTAwF25yjHXRsgZVMFX4Rump
	 qdwESqhU3/mdJlpjJIQD3elBlDypMaanQ6RxZxc4JIEGSa7Agoa0KOKQhNRQmr9xXLgks
	 ef5USPizl3ClnkuA4e2Q9G67+Eh3Lm68/ZzJfPq6Ou7o0IDrUF8VKVkZ+OYnlrBU70H9h
	 yObPsPJ8jilqTxSJ+xotNaCUBXlsI8LgSBWkTh4aPSSU06aDzE9IxGFPuL/PbVbEUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
	b=U0WfEvWQ7qwUpHkmjIiEtymIX0HhxiwDU7lSYr233FZZ2beawiOh8roxlVa4DG8qNNw+
	 tyM9SIGEc0+804wcTrDx2x5BMTMDQxN3LZWb/JgBrHOT/CC8tV9F/BULP1PfPvI3nrl9i
	 VQ07NPGcBFdTA6Gbnsj+F+VPQ/QgKfuDyyP9uRIXzg4nd9i4gpnSDshW43Ompx4G38JJQ
	 OvRRpBwgYNmOdTrhQ7vceBXQWnHAE/SovQSbZnKG/51ZFgXI4q5bjL2Usn8LrlweN7r6/
	 3q6JR0Ae0jAVcV4PZmPSaaQwryCsvhdvInGNjrk6CJ5JF2JgsE8C6FqgNmg82M5otKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RcKV8gJa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB0D606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RcKV8gJa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQPsh2912896
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=; b=bp8yISjCyMDfUqIm
	jtRKh4oeXz5KlhsD6ySTHs6b5wPzODEUvu6sPglHul97OERmK6DTJrF1RPQ1twEU
	hNjdILsHzTBKSXepr9nsHNBnDw2R5AXXSsaGLX3/h0+nj8eS6U6apd9FRb1j2ZiH
	3D8OXe6QWfcjGGcmvu3GduLG/ULqXPfEMCcq6kZcspDlWAHDQ76MluplXlUAb72c
	3jPrvN/6FGHMuWT4/srEO7ZvR6beTpZBzazBVKImBzVflIH7VoX+4YKfDfsoiBs4
	fokMQTiTGFFXnj4v91Vk0i4ytzT9plQyjzjoI/Aor2n1qKCAnW5Tc5O5SHy5NPMH
	83Rf4Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmfwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so23293137.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514837; x=1798119637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=RcKV8gJaHsf/5yNvJIWmfta42UGhpW7Yu0z1+mH26LXm5GuK9Y2Ls+ILGxD5qo/KA9
         SoWeeZuA092dMOWvdfPBu+Frs2KXdpBGmLre661C27dl6cVuJ7PH9/DaGTfVZYQQV+yw
         gv8yRnZRg3m/JQskDSVjb0gLrAbc9cFEVszqSjFPs9FD2+i0YUlzp4JN9+1gT7fwssHK
         RiLxeuCwXCw3FK9kyUm3aLvdF4VrVzqit+cwn2OubnGQOct8lbqnBrGgAMvA7DK6pfvZ
         CfKXuwQCSPn/xiVbgysLCiK/1G7HwR3MhPG1JJI40HogQWrnjLXcjfT1uWfo4c+vKjwk
         XuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514837; x=1798119637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=IiV/0aN6AEGUjoB0zojFnqcVrIR/iTlsioGBhvC7wNnUSp2rE8NonfXiaIXoM1EU13
         bw+yjD6IBFnrogWzTNmSbakHThJ7tPnNSqal/W+DAPBWBCxbdSsIFw6CUJNNF4yurBom
         2k6/TD+U0AeOW95E+/Y/lTAGfJ3Z6m5QHRsY5wxpvJAIchxRUuxBh5XXeoAH56FMWktW
         BIOLcwCYr0jkkwYxu7S2IqQOue5nEDhiAGF+f9YwgzQWnROGAX2/dJi8SvrSsbQHVxP9
         xpYSpWTPE5MnST6isOQnzv17dGy2oj2g1eB3ARC2XqYrLKymh/3PEgu3WeuhAmmuGuuY
         z9aw==
X-Forwarded-Encrypted: i=1; AL+hErHg2ku4aYF12J4GN96syF7YIcj4vr7OJ85ke4rkgM2Cj6Ll3l7ItlGiErkWTP3BcR5YYSh/3rbt8LgL@vger.kernel.org
X-Gm-Message-State: AB4q+uH61u9ymDrc1X5DrKCmmlyOh1YwDKTBLSV8Yj8IrKUEw6RCStpi
	oDYZGsDSF4UPKKcMu7+ka+COIRbc842Mxz0Tgn7UPbuPDk01oI0Y84v3qYD6DZxNBT3l2GcB4LW
	r2YslXA41FnnIaUteXJ6IxIe3wmigaMnVfheeuivBuHD3M0eDZJI2xVXsVFNtQtV9
X-Gm-Gg: AZFdTZemleAzyNpVY3YM5pQESipRkVSSDiDo0bOvMTUMeb7iz1Q2fpq65dHnGmvn/fT
	2ZJ8tpVDPm+l9Ud5nd9IHNsLB7QB32qAhug8yeNUKE0pyROmX4lrquz86yWhENoXRg6daagUpR9
	eWC5OKHDTDGSysRLmPCMiL4KGMdoeRVzoP+VrRNNF/wCMhHc54V7wFMkCKcgX53m3ahPOa+/nqE
	0TspbZ0RbD97hfJmGMIahoEgaBkVaaRGtvZuKGaEFq0IfaoQUU/OaPSL+EPEaA+5ckuvKd6ou8g
	mGMHbSXqVs+CmAr9fxiqgm0Nk3VDs1FqzDrneDyXSxvKlhHsum/z5BvSXi3Q1xk7IZIVR5MebMR
	N9yslPypvI/TWler97X4WUQwuq9z1VrH1ht0mn1OFWRPqWAsY1XH6U0HqfjcaMB22GhbIyNmu5Y
	RFWGWqdg==
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487606137.0.1797514837544;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487587137.0.1797514837035;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm625472a12.28.2026.12.17.05.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:40:36 -0800 (PST)
Message-ID: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:40:32 +0100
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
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
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jfRJB1mSmLT9Ix5PNRrGhAAP4mJqlPSG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX0iEF4BgMPj6/
 9nDYn+EDlTQD/ospwqa7cm2FECiVH5/WFWOeCrgwrVFRpBFCPFHLTe0kNMXIGIBcghVDxs8tJ8B
 d/WLPSQrJTY5CUUDr91fJMbQOnLFv6A=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23e656 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=9RjiKY80woZDA-fvT_oA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4jjW8y2AyJ1T
 JKE2cUScbR8qUVXwTVtMY8ALIamsiGsPmfQqi50Pp8nYs6HFxssP8XN2mKtDUIu54SAl4/QrOph
 BWoHwU1Fpz4cP76LGBAKbBREXmm9QefiLLIKDdZJT/mxgpgnfbZ1SqX4IU34LKJsf5U4KRE8Qx3
 JSPCW2AfbMXwYqrzE2omyFnBdZFBmo5vJQNhR8IZDGywOaKqu06bAxjtk823f5rhTlSyrmAPnZH
 hL/k7+wrBhWZ/lpXIXbt5kGkxK860G/5mRN6iNqNr6QujI87+pJb/PS7wSqO4xUMxl7N3CwYjlu
 7H1cp+3xIKV1Ww5g9eNyKYsFGoswskPBqb0zFo9ThXRDMdsnsRDUWwXpjKsIf8IRlkl/vbhdCK1
 Eu+C8K1nwX/gVgL8gtc1S6utKiR3h8a+/BxzlMJpdz0LLM1niLXP5BBg8RTh0SgjRhYzLVpJdts
 EYz0Q1ecFrgj3Ut1eSg==
X-Proofpoint-ORIG-GUID: jfRJB1mSmLT9Ix5PNRrGhAAP4mJqlPSG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> index f1050d528957..6c5acce82a7b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
>  					  <&mmcc MMPLL5_PLL>;
>  			assigned-clock-rates = <624000000>,
>  					       <810000000>,
> -					       <980000000>,
> +					       <1040000000>,
>  					       <960000000>,
>  					       <825000000>;

Do we need this in the first place? Shouldn't we have a
clk_alpha_pll_configure() (or similar, with the new driver desc
stuff) do it at probe time?

Konrad
