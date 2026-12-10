Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911249;
	b=N9ObXsACMdEyQSKRO0mM6Z5eU/BEM2wwoA25dH/SaKccw12Anm0v/IAaYjXgOX5Cezz3
	 bil2s9keeGJHx8D1Ed5QI4LD4gl70/S6Pws0V2bu+SVebCP2shjdQ3iPZlz9cefQkv7OS
	 rjJOuRwiUE891n4eQggtsQi2xN8NcrcNrqwfHQE366DJj4eJnThyYZ8gCNlB10qyVhDI9
	 S5t8Z5qCZVqrl3C/OuUl3qVMgual6u5b4l3y4+uNZxyjXnaKKbGy2t+nJCPqt/i2porTN
	 M3zg4Do3GA64eOcFBJxfX7HqrYNvlxCokJITx9eYcGrvJeTPWMqIj6St0Y4G+8ApCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
	b=bUIWm3uTo6Ro43YePht4YLmx4DaMtaegsa9zZZWkKuY4UvBOr4NV7lws5VpSfzIvqL6c
	 3t9RwEfJEK8mB80kqKmxVgv3jkeE8E6tIv58zkwBYU4AbQZj4vc3cqdkZD87yOv4ofNJu
	 cwBWD2pe+qATLVCQGXPoWnwk8+Qz6H827PjwuXPSJHBHumvjo7PPdCggleh0gxZPd0n7B
	 /7EFHd2I6GOmCCoib5yf0Lyyg+ZVaYqI9csVNqygXXf7CPcr0rn3qLhjGBQ5kfdKMVCTO
	 bA6XP9489sOUygSL9YxEeTOfzrcBsHoamVZVnTWkntvLgp6Z3JVdS7kjimDXZoUVAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHEwBMXX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FK6r05ji;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335F1606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHEwBMXX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FK6r05ji
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwgQ1715455
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=; b=YHEwBMXXL9/ZWSnR
	4PuOzsl2HFewlF8rhd7E2KjmyB7kC0tqFnynjutHzbBCnEEp2DfBOPWBQmIoJ/Ul
	xCFSK08fNy0XdkbBPDxxe0QNIqqCDlPTga/5IYzqMIaFwY556nlOho/1Rv9UUFEW
	3w2IdXWmZAxXZ4Qaa15W0b5J+pR1FAy6tQXwSq0KWzTrgsS8vXYSz8H7JPE4DNJq
	LYF/Jdi1hp5QC8YHnIw8zh6P4+aBrur5oV7Am51hTDZ7Zq7phMDQyLm5deHa+gdN
	1DRSUFLEpnWqgrXFNzewZmijMISL9mTTn580irprOt5skPI1MjYJVa9PzB1qM/WR
	6v6ICA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd80y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:00:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4561851cf.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911246; x=1797516046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
        b=FK6r05ji8/NBB9S6o4RYubj9BY9At50OCnmk/d032Zfnmfhv+GxwcYdRC0WVQ6QH/a
         AUF144SC8CikWjQ9Ble+zQX1AtbvdfOst6wOT00Gi/VEDJlZ4b++tZXffPSm3uajqkli
         8I0AGd9UmrIpnq/i4Klk15Ab2y9ObAC+HsYiI5JMFJ3xOtuWUL273TWwFD+xG/BDSvsa
         mkJBryIO89jiYFlYhggxM9n749gRTNF6WhPEovJbGJPZAm5UDdoydaHtafjwXqiJB3er
         TiZJdMKbJ2EtA/Bg+0Q81Gc08pNadCYCwfi3l8ajf0qKSby6U9r7gvyGDGFyBngG1yoU
         y4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911246; x=1797516046;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
        b=vdty6fa98+7jd3VA1/R9jVaRKOT4DdA7g85yXVD5Qbm7EYxXV5y0c3ellp66is4dcz
         BbTZmTpSTJXCc9EjpUrCDAVig/YKCFKHLJzffc9k8XYWyRmOSxhn6pBz9W0CH1ai/Ug7
         UilCbk0BMRviAtQSq3wDlD2fXrONHqKCrBhMM2KSN1bcQ58YH/Jx6wCsl+VuRjKBm3Ug
         ecb3nCwMNKWskUHq5IRJy3Ejgwqve7Vib/j6R9QZbOXYLb/xlaYCS6VNcKTQbf3Vdqgv
         N41WvTWi9H95G6cL06zPlRXZ47WQ4o5NNapi2YhffhG6fktHSGOxTywZ1I4JT25gc2YH
         Ww0w==
X-Forwarded-Encrypted: i=1; AL+hErH7qy3BWEeD2x5mw6qQU21oRRQK/wk9ZxfDW/U1lZrFNZS0GgCV/xRLEnda/8Ky/bKpiL9HTxOnlfyC@vger.kernel.org
X-Gm-Message-State: APuU4Z+O711YJdTHj/SzxXd3Gd8JmWRay8aG9nCrbvxi6H2Uj3fNDYj+
	IxKt/WUn+TqthwU5/SGM9IISTG01Rl3hXefs53+Sg3KgFzhVCQNNgU/gaV6CjuKJ4DTbFffjg77
	yPzNUsiicYaUdezTwwXOzJjOr7qkNw1l3Hkax87Sn9GKyWnbqtzQrCnnDTwIndpqw
X-Gm-Gg: AZFdTZfU5XKkXxnIBX8hjP945f1rBmysFODMFcgg+ULc660/A8dJHddZyDYDbYR+prK
	0fW10cy8IHDNNE5swxnXW9MoH9LDGnLzKuS6slPB7l1wEszDLTpJod/4rGdaF0IQlxWgA9dv7qh
	BWhj4HVZ/NJUgPNSBUzqlhH7jXzScpUa3leczf83PwZGyMhmwpn4SyXtj6j+LNCzmjzgfCH5RFR
	XvfGEedTEuuV3sfG8+GWwD/fB8xATc6po5VwglopxxeywVv67OkJ2ox8tGj2OBpEcgLFE35gYlx
	TVR3z9j0IVCn0O1HhYrncD3Wh/SCpHPo8tLsc+Va0+EcFaiyW6ggZhs4Ht92fFZsLUGnp4pocJ/
	tFPI2nHCZx0JXmnIYRymZQCV9vaAFmyPURLKRzdkUF/ajabbMW6S4HYVMyE7z1EHrT0mZbZ4=
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr65813861cf.1.1796911245338;
        Thu, 10 Dec 2026 06:00:45 -0800 (PST)
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr65808511cf.1.1796911242120;
        Thu, 10 Dec 2026 06:00:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:00:41 -0800 (PST)
Message-ID: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:39 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OY84f94FNbafxVbowCXlfX31c0y097wt
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ab08f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=dwSrJAkDpYlKAi3w9eMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXwduOGyVt2ICb
 JPZSVkjJo6PCgTWWvOCFqwolispnhPLHWdpBT2LjcgJZKj0m91sP2iQoIOIuh4rHILitGnqAxNT
 j19fEDjcNYiWuI2XoT3EuHmIK0nnBWE=
X-Proofpoint-ORIG-GUID: OY84f94FNbafxVbowCXlfX31c0y097wt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX8HDoV7qdLFnh
 BUi0qXihkwL3waiIR14OLwUZAFRoBpvlX+JmMmeyxYoQruP2IL7fU34zeAXbLvoReIyGdFuJN0V
 dTR9YyTdMZUo7VtjaeL0bpb5b6zpFwsAbNnV9JOl/rAW7cpF5nfQARg0ahuMS3qJtQdY7tulkMt
 ZDllMrE1y9BeNZDsGv/vodahOzDhny3JFtH4Oh/h0cCAJTaxI+xljx4M2WoWeYXuwxghWC8wf98
 cV9MDo/TykD+6w19hthWu8py+pYKlkYNPTgK5OJT1VtGv6ZnlZaFmptiGK1kxmjJq/TJOARNPhn
 4YsF9JmppMbUCIP46p2ds9F7sT6sUevxfW9gSyPkk0YpTkIVaOd+oOQDOg51jZgvhan0lVrxH1l
 2LpAQ8p24QSQap7k3qpj4IfpRbBYbJG9GGECIe4+QOBFH47lBvOanFJG/ubY/4mFc+vOF7lL9OG
 nNO84my5Ni1e1vRJfxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> This depends on the fastrpc driver placing SDM845 SLPI session buffers
> in their session ID window.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> their SID window"). Please merge this only after it has landed.
> ---
>  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> index 97897dd1ecf8..f08ec998da3f 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> @@ -3525,9 +3525,22 @@ fastrpc {
>  					#address-cells = <1>;
>  					#size-cells = <0>;
>  
> -					compute-cb@0 {
> +					compute-cb@1 {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <0>;
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x7a1 0x0>;

no dma-coherent?

Konrad
