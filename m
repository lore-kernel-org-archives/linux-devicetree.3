Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874067;
	b=zZzcbL1pucOufgEkKey4Mzm4x/q/PsLRpQJfEamNvkw9t0mXw+ZAsE0sqrrD0KmW84HH
	 q40Pw0WCl93yHG269bAhU2x6g40YFbt5zax0T5B2l4BY5CZKcoBp4rs4migc9KPkDcmgz
	 YY8RHe/RNOoyvNF0QRkfOjXqPnWSZBuzXGZEcG4mOadFZFFHfIjYNQUnjJFL8Gl80nt9S
	 aDAKZpgHxZ9CuG2AG/haccNag5BgiCuaD1k9GqIPAbSsnIioicCH6oYHJKM5N4troTC2V
	 bg/haj/QFhkdBXIoc+qUXPkCv2Qm3Z1kpjWs15vDqtTwl3zJdv+HSP4lHJVcv9Tj43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
	b=KC/2e0JSR0cykXsHguHI+OZwJowueXcA0eK/DRI4HMQcMUlYzXekD+vyra+BY6YN4Ai3
	 W+JbNYtI3d2CG5fkInDBNngFwPgHTzvXhghGtUxwSPlbA8P1SxbgKyw7X8x0OanYPcF4U
	 xb63kBPRqXKo7fH65oWpiz/hz7AsijlIEgOY+Vpt9AvZLuO4cXpfv7T8JOFLywOm6rsE9
	 f8xf5+EH6ApcoYWE+71NKCwSY/mnWqySKJCS4pddpWDPt8lPxCk7UMoYaWbWMaWrYlIQJ
	 l3iBZoVjf2rwVvPLKfTiwc2T38fdpr8QCjrzvDR8jAIb+eP3CnZQp+tbkAffLM7BYsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkX9axRK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vit3ZxO7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C042C606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C042C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkX9axRK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vit3ZxO7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA266qW513344
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/bnxFxClnh/CUrAzIrDDOxjj
	m7By1Xos/csj1DtUo0M=; b=dkX9axRKxmfiyK3zjSNvbQBC64EWd4TYVWCKeYql
	lSpWXmGb4ldY5X46r+5/9K5rszvhjJHLLoRtD17+V2b2tIH/f7RJZ7bY/oOopMz1
	mbJGdyJhhIB8RgiyS6JPKthD8+20Dh3ukRHMqPw9lFmPw67UngIxG2RdEEUQeDqp
	GfWvjHYaaIvte3E32LaAvvXl7mGh3EY+kX8f5qXnG0G6PfQlKhXboE8xUe0ooJ88
	8xk/Bw8GMpTpkbK1NOuQljp8+Xwa+4iiS/tTC4A+5ztrVPHkZYd7Zls73pvCLSuO
	mIRS6lM9c2Yp6f1aMkY4v0MLtpAKOKExHcqyIpOtnYe70A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k1vq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:41:05 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so2048954c88.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874064; x=1797478864; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
        b=Vit3ZxO7b9fcd+dSUI+FZ/rOt3WLmwLB+PZCu8EPixtL5ub7na635WZJvTzhs4/efH
         im0GBMjZPu9FkGLYVfjLYKzyO2zlkxnUReGaecKOm9isL6aUZduyHos0A0AJvgHkdZHg
         JDkznZGw1JHDogIM0o3S+ArX2z0r+pZo7xZVoFyMpJJ17DsAVHWedHHjA00mPqxtkTk9
         JH+cfgvr+PegiSemW+CzzHdI5O1bC+Ueh7sk/Ct8ukZIxi872AD9tfh/ff5rQVesjw5x
         ctRsOXd3ojFRrfe+ZBvu5aoJKWkvL34Ybz8ogiGtwi9DQicglVGrW1b7ivah6mK9Uscc
         dkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874064; x=1797478864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bnxFxClnh/CUrAzIrDDOxjjm7By1Xos/csj1DtUo0M=;
        b=sPL9ekXqyZVx3SPU29KEFPfWM1pZHTLsGnmCI01lTfXw43Mmuoh2lD/JNOUnTuQTpb
         lK5GOXgH+Vq2WZD4dMcmB+MYvEHK35C1QFMduPkqqO1FgVASnkuvw3UM8boTKXMJS8zt
         jUi/OqssZaAM6JI+fIg5+qiwDiKHe8JoZ9fPbcls/n6qearwU8lW8NNmlIab1/BYLjFi
         a6K1LORu7OcyurZvXhQc4zyz0GECmOnpCEXZLyP/HKSW2RAsB8gXew0UWnacu5mYwdHN
         txGFm2Lx0AYxvZUSZkQWi5/EDRsNqg079Y7jq/PvBbRcFwIXZivHSYJeUpUWwH2n0mXP
         bccA==
X-Forwarded-Encrypted: i=1; AL+hErElR8okzh/7dyrU/BjkGrbtVMDKt2ryNjGQzNtM34ENybnkmk82OJ0BZlqU1IKWqFUshqBpHv/mxcXN@vger.kernel.org
X-Gm-Message-State: APuU4Z+MkHu074sDL6VdBZhyKP47RGAyrUk1pCIyI51t7dbJbe+VzH+a
	SPslWYwHv4CNjpGhU7eQYT8GlugfvsQDwSUm69biqiVeQgylkEWSXbFvV+K3HXEvloR/l7FnZQ8
	8xjIJdX/3Yxu0s1FCUxMRWbzjntd8/vNeH9M0iZQVTcBC+/doYp4Zc7bVZ8QyGX7a
X-Gm-Gg: AZFdTZdEG7yWpJoIQYCODhqv2kdq9ohb5SA2YEnXywbj3NFCmrH/FYPJbMhOFK+UL9G
	gqw4AChCEGFN0uo7LF9UEX50UGKMc94aGchaInfxK+VZU6FDeN90tnQKe9M9utDX42jnjB4N7Fh
	IrYTcD38HY4Eufs1u4lP8FU1NxhUmGu53LzLD37qDy+B7+7WkYSobGu5CR6sYhZuqKQE58cZRki
	Y7qSQswHI5EnJx6W5g6KtTwL9f04TjrxAR5rAxWzL4oNqVCEJEGNvxpabZa5RnZjSiaMNvSxHiI
	Lqv/BaghqxVwbU94CVcPdS0+gTDZOzvOpCbovZKq926m+Y4HkcE5uWiiYnaYHeUhsmmApXRgmqY
	0yaDfLYcBpCti28BIqp94NEZav9K10DRQ5bCC4p1th/6K+d0SQ3OkosQVvt1kiG203iczAY/W7A
	uno39GgAAiU4o2mu0=
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr4051086c88.23.1796874064527;
        Wed, 09 Dec 2026 19:41:04 -0800 (PST)
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr4051063c88.23.1796874063944;
        Wed, 09 Dec 2026 19:41:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm13208697c88.15.2026.12.09.19.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:41:03 -0800 (PST)
Date: Thu, 10 Dec 2026 11:40:58 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <axofSgnSTep5X9gq@QCOM-aGQu4IUr3Y>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
 <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 1QPf73kUum28ieluoU-Y1yFdXgvyCrto
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXyeMmuV9JfbQg
 mAUm1re/p2gptIRbF0B+ZgEod8VYNzZW2iYbZuiIuRdTqbspo/T9angnRpQrZ+pgCSNAgYVCuhB
 vHCa/lF2S3HfU5E3OViJSyo/UBY73/U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX64YUdkvcCxAP
 x5nDGwnMRC0o89w6aFYnKb4gOTUI/v6DCep9kSsVqQPhNsjHR82i+zTudN7g6eTuzw8xxDddCMn
 DZGk8Wf+BruRvbLnTUuKjHJ8d6aDu1EZ645icSL5G56l/TuqrIQV7uOdTogxV3an4SN8Qc/hlha
 OCjHmnfUmkMrKyEFcxy0BiP8hLYc/QeGXjGN8hwhKCiNou9/Mdx0M4JK8XeU5cZ+iKjHQg63Gcg
 LUTOnd+xs69hByUjT8h/oWUsg3/emQIK4aoNKchvZpo+92sEce+vk7k0b671s0bs3jFPXDXQKHN
 rRimwCOe/eYK7Atz+RmCjVa08mDJBxyFlNxVB78m+y9lr6lL+Yi+E9Y+4wO5KPw44kBOKyrVBQ2
 dlstBJgHDzkhejSW1hQe//Ph+pbgnvWftuwh1Iel5VpL37jr0lwUNExhRWtbCIZdE9GFPUWPgbp
 avq3R2ZreIDJpLAoDIQ==
X-Proofpoint-ORIG-GUID: 1QPf73kUum28ieluoU-Y1yFdXgvyCrto
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a1f51 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ddVm0dDPKpXkE993MjIA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100014

On Wed, Dec 09, 2026 at 04:40:15PM +0800, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 3081 ++++++++++++++++++++++++++++
>  1 file changed, 3081 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc496..741600188981 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[...]

> +		itnoc@12000000 {
> +			compatible = "qcom,coresight-itnoc";
> +			reg = <0x0 0x12000000 0x0 0x2e80>;
> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb";
> +
> +			in-ports {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				port@7 {
> +					reg = <7>;
> +
> +					ddr0_tn_in7: endpoint {
> +						remote-endpoint = <&ddr0_tpdm0_out>;
> +					};
> +				};
> +
> +				port@8 {
> +					reg = <8>;
> +
> +					ddr0_tn_in8: endpoint {
> +						remote-endpoint = <&ddr0_tpdm1_out>;
> +					};
> +				};
> +
> +				port@9 {
> +					reg = <9>;
> +
> +					ddr0_tn_in9: endpoint {
> +						remote-endpoint = <&ddr0_tpdm2_out>;
> +					};
> +				};
> +
> +				port@a {
> +					reg = <0xa>;
> +
> +					ddr0_tn_in10: endpoint {
> +						remote-endpoint = <&ddr0_tpdm3_out>;
> +					};
> +				};
> +
> +				port@b {
> +					reg = <0xb>;
> +
> +					ddr0_tn_in11: endpoint {
> +						remote-endpoint = <&ddr0_tpdm4_out>;
> +					};
> +				};
> +
> +				port@f {
> +					reg = <0xf>;
> +
> +					ddr0_tn_in15: endpoint {
> +						remote-endpoint = <&ddr0_tpdm8_out>;
> +					};
> +				};
> +
> +				port@10 {
> +					reg = <0x10>;
> +
> +					ddr0_tn_in16: endpoint {
> +						remote-endpoint = <&ddr0_tpdm9_out>;
> +					};
> +				};
> +

Spurious newline. I will resend.

Shawn

> +			};
> +
> +			out-ports {
> +				port {
> +					ddr0_tn_out: endpoint {
> +						remote-endpoint = <&tn_ag_in10>;
> +					};
> +				};
> +			};
> +		};
