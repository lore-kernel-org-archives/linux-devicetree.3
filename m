Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990205;
	b=nIMIg0TIyB54EWFplynw/VQ9yvjJZks0xLzMj1S+GgT6xYe9H03INAd8xCiXxO6Pz6dB
	 yegSw+csrOckmeL6tNFKHiHnP81dY6Fn3cSfWxOd1f6MeXmIleN5+gc7WvnuSjKzPocD2
	 g0FL9zRnRjSla+l5me4QgQtO1FOAwrYi4ooQ2SSfGCsrBNkFICYve3HUN8IwfPgwPOFQp
	 fEhnwaLX/UKYslIv5KhxV3BFCd4uFn6gQiv6+V3v6gb+JIgHmvmGRbfDbRN2CCfeAeTkI
	 tbzS8qkPFezkVDJHkecXPa1xnj35wZzJwwknLoCJe3keOKI4jqLUv87PYJBIhk99LZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
	b=DCO51U6jU+Y7y3V4yU7dVeicuwPhajXLP2UVp2z0f2Vfg7frfsMvsNb/7m3F+UVMCrqe
	 xpaQXGqoK/xMTE8GK4EpoLoeVad4hO8u0/ruUb+5cTMOqeTgB6dXT7utdw/N8CZZkeCV9
	 oGWqZAd0uAfMkJr/0nmBXCyUsCir096plPn4sJHGWI9nmEyfbyDBWkBsko392YfXIyzYN
	 ftpCe9nGe6REUP87q8xJcSILE+U8g98c+1joiBa1mE9zUFSWV6321jRvnxL2jTZ8lPY7a
	 5wS9VilIbP+/orLenJ/JoLUHgxcPhnRXt5EZg9ZIniz7dJBQp2h8cNtTSJBiUpq/qzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YXAr/64l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D523606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D523606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXAr/64l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSbn3405983
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=; b=YXAr/64l9Cs4TV04
	QHMvOu43S8Qiyoc1wmAwDAtkqmNwTC97SiHNKQUB/WuEbWfa0i30ErMrfI5GubYA
	XyQInqyT6yaVBwkeoK5ZwF8DpkFEzzdU53osP+6zsQMToCUW3H0Q64Jm3M0oQmxd
	2XHax3GZCkn/PbvCy8hZPm7C54pTZyIHv/V8PINoF8DujrvWssYTHgF/Gh9HEEqh
	VfOvC68zK0mDQnETtw5wV6tjyTuMl3lcqXVGnown6F87oSTX2GSTt4KHh9GWpcPK
	obczSqsC23cNdvNyukq9HhPupVzbs9mugUyBhtSic47s3Bo45j99+w4zbsdGiSvB
	+pQNLw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbacks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so2230601cf.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990202; x=1797595002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=YYfvwcVWYV0IfA0ZK0akMLy2dZK4iJJaYoSUfva89BFRRWjqMz+ge1wWcUZLI7rnyk
         cYNUsPcTq5g5UtYo/b0QX5y9LNkQZ1LlHxkKtRWH4YDV5t8so47nBXuTMmqJbrGlOxJR
         tTBK8M7inQQwuEfgq9gVfm7PFpWxZYTnNsMV6sbHDTe/DdjS8fnunqvVHrx8ORxRXhmU
         dU4yqaGCsstOPD7jSbSG6XwO/zMhhCN8yMm8jC1eF7zwPIuWamkC9gufIcLGiyyh2ZfG
         ZbrMwqZeciv5CU7ciR3zAcNoInsMSCpez/OZO5YxlMix5DanPFSCB8zW8LAlTYraFsRy
         7h2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990202; x=1797595002;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=jaGkGnHht6iT/pLnkJykgzJjfwQ4sJAydz0Z5dahwbmYxtrQZqMuMtsCcl922T+b8a
         BEy6xXqcV3b3rH9MmWWUrT39L4hm2FTSxMnGGFT2jy0MUkFsogbVZRBoUTDE5bdmabwl
         Dow0+KxlCdW68bqo0kb1wv8C6XHCFNVdc02gQOgOE4ChjPetolei+6D9zXMN00hBF+6J
         BbYDcLGgOKoRP4ELP5pbtjETLekFVJHnjxcd1t7TvoMR9F3wQlO5Qh8eZPDJNrXtYVug
         HuPVqVBAFj7eQ2SfeJ9QvpkpLmwy1Yj6dG5t2ENtm/Eu2whgJiX+PHjyGf39zlJAgJ09
         ut5g==
X-Forwarded-Encrypted: i=1; AL+hErH2adfbv68S9v5whE0Bv7TZ1KIQbbUu49bBRBKZ46xgwsylwCSvUES0RJBjO1PNx1SAbi1AgeBxLfvN@vger.kernel.org
X-Gm-Message-State: APuU4Z87mXQdShYVdwHw53ZQnP3Z9Ym0OHQDXyRwv9GgX/iLesH2lmBU
	LyXxU3iv4iU/P2uEN2Dv6tHScrFUKQ7SE1ynMjisfXpIAmcnWLyMZEN2qIqkwxySiOImCD9F2hq
	E7clMdBauJcGMbJQNxsYq8QDxqhlZjEiQvcNsPJtc9fWRMrhzOyAuqU0d9F0CeUx3
X-Gm-Gg: AZFdTZeOWHTpqrAk7zfYn2xem+zrnQZepIKDhue8ys3gQH/bJ61Z/O2WUdaVonBWIPC
	Qu3n8zyJpqoRQY88L7V98VzB6Tt7DFRs5x2qSMBQQ4hPQKdzp/6Opz+jMFIZKjWxOfUyQ9EuwYy
	iexDPwS5zpZgjVfeUN3XT8XFz85IZB1muijpEDzmtk6j2bWpeXIufGS3C+a8m1LMa743yzyM9XW
	maB6rEV1JQo+OPHUGXgXXM74h9bRAEOEH6xFwZ0JzMYvyWaQs7Wk/06yoFPqyi/f4e4KSGDgqgY
	lqCGAZGjAZUHPPmcEkCieMMdHE9z79iwCdJHmReCrPKmKgk9dpQZ9ToXzkThLdmvmndoOXkf2Ys
	LOoDfha0GwGg+xaBJN8nPH5lAFwZhrbFSQ+GXqkCwb7FTZzRYA3Qt0x1wFhtDDOQT61++epc=
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39823081cf.2.1796990202218;
        Fri, 11 Dec 2026 03:56:42 -0800 (PST)
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39822751cf.2.1796990201639;
        Fri, 11 Dec 2026 03:56:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca72csm72159366b.80.2026.12.11.03.56.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:56:40 -0800 (PST)
Message-ID: <40e56624-fa39-42e2-b4af-88180d1a1872@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:56:38 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
 <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: s-NwtSOVgFe67Ykv9SFLs5Zgnta_JrJZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXwJ7hPbyLAs+K
 srPh5rTh/cuXwTLVdH8WSRaEmaNcWUZpgOdENS30Zpw9kefYCD/PZWU6m0nel4w1FaS0AFmHZ1e
 OPb6X+sz+drXhv5WizlIqp6Tr3zwj2yIRSg9p7/rDT4LtM1Ps9BP8+q6cLZ46unPMoCpB9K0MzH
 /t8QUAMmMEiSevWZEYYK9amRNWY9Imc3QnLxaFeBWLcWW/zXklUNFO94E9WW9RK5cMlS/N7vQxZ
 Tuw4NLg7V6ZLAdaP6geNt7Wg/ayu5seEJ1LAHyPplM7w4pzK5p5I34QcDv2VTr3x6Vz7rxnUo33
 PNyOFGCeYETQCukg3e7tOMnDVCsg3VBjOw4zdJV9ASOD71nDWBYF2e1krteYk+aMfYHtfaz2sag
 sH3+L152pWNOmS4MkSFyW/wq1gqtPMK1dWGsLbSmPrpcnV2s9gxWx0RlwQ+3EUXpxOj0knxBgbs
 6WRaeMe+6mop7AnZeZQ==
X-Proofpoint-GUID: s-NwtSOVgFe67Ykv9SFLs5Zgnta_JrJZ
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1be4fb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=iHvFKtNKsoAyxcb1hrUA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+YuyP7eJRptL
 V+PP5rVwT8SU1TBOK987PdArLoaQOqLH5QuETZdLlkpohm299dt6Aj5s6qCTOurx6jBpbhfc46W
 LqI+69pTZPKKxPauQ3XT942jMBpEYCY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:22 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the LPASS/ADSP PAS remoteproc (remoteproc@c200000) with its
> SMD edge and APR services (q6core, q6afe/q6afecc, q6asm and
> q6adm) modelled on MSM8953. The q6afe dais node intentionally
> has no MI2S dai@* children at the SoC level; boards add those
> along with their sound-card wiring.
> 
> Keep the node status = "disabled" at the SoC level for boards
> to enable alongside adsp_mem and board-specific MI2S/sound-card
> wiring.

Please ask the LLM to scout the last 10'000 messages on
linux-arm-msm and adjust the amount of verbosity

> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/msm8937.dtsi | 110 ++++++++++++++++++++++++++++++++++
>  1 file changed, 110 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> index 7de6447de..3ad4cef11 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -8,6 +8,8 @@
>  #include <dt-bindings/clock/qcom,rpmcc.h>
>  #include <dt-bindings/interrupt-controller/arm-gic.h>
>  #include <dt-bindings/power/qcom-rpmpd.h>
> +#include <dt-bindings/soc/qcom,apr.h>
> +#include <dt-bindings/sound/qcom,q6asm.h>
>  #include <dt-bindings/thermal/thermal.h>
>  
>  / {
> @@ -1840,6 +1842,114 @@ frame@b128000 {
>  				status = "disabled";
>  			};
>  		};
> +
> +		lpass: remoteproc@c200000 {
> +			compatible = "qcom,msm8937-adsp-pil";
> +			reg = <0x0c200000 0x100>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

one a line, please

Konrad
