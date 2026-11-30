Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034972;
	b=39Fq25uOKXQG/bw2KxBCc59D4ZWqGpnOFg62CXvVYiZmSE9ReWxuWmKsj40tdjKa5r6F
	 HqEYuM7V6fUD09cvcVDcyoSSa0qCAkucRnUnDu6LP6gEfVMs9RanfuPc7e/iABWdEZ5q9
	 EQcpJguBrM9LMpBeIrb8LuI0lGjIg2S9Hdl/VnsZZradmbSJM0cBStUC9uGNxBx9Yqez4
	 BxfGQYYN0ILdaO1QMHdNmn5YJM03gLiz86rN+zSUPKsgZ1/QFsjtyPxDbOA2VXX5DqEAC
	 e4DijGfJuhVvezxqlp2/oQygikzIPHFVD6aFJ47XPrOwrCJ3NuF9J1qUxxPrADZ9h1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iPShps4jibsEdRsj7MrweBJPm5svt9Vaj/diODQVm/8=;
	b=DdBKGxwn3nZAiKDx1E1yX8cn2H0qpZ3xg92AA6FdOzQeXm4v8DI25odTmvHU6uPx31cn
	 z7UzWVLo0aFYHtEv/xR9CrToJ6adkdfBwhufuD2ZVkvVPF/ToDKGLvOPfaNO1mR4Z3UjT
	 qTV0RsOvyClbHNC7BCx6JSjZrNLqrkwRI+K+7rYGyv68K2JXLfgXbfQdr23pyba+1EgI6
	 1/9w2+7bjehogWxMTV5RRHOLkHHl4zY68cH9El59Prvbj7ZRpap35UGeWul5vr7bZjCAg
	 BQQ8HdPslS32+Dfnv98Z9rj0vbhiWQwh8Rdu929qlC3CfJM4Tg4qujg9x+UpvTEQNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Muv+xkF6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jflEPOfn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10A5606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D10A5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Muv+xkF6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jflEPOfn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Usid1721319
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iPShps4jibsEdRsj7MrweBJPm5svt9Vaj/diODQVm/8=; b=Muv+xkF6iT2kP37w
	J8kw7KFWH7Komo98RHzvQQBnU68OkRDA9lIaA+skGhw6Gt5Spd/GLwB27GXdZVEo
	eEuGLl1Uy69LdNsSnfx/LTcJvBkF3tpOjEf+8GAzZeIPGO2V7Llqn4ihwWNlunOi
	bgSInJUvoRxIh/YcnE7tMoHstpMXxlPOjyNsCQq3UG9++WqWi1YorMyzKwkFhzv4
	xZW3dHUs71HB/HUqxtYgMAwRHCi7J6m4nLEKbJzs2lCaD8RiFQE2/Kk0O0cxd8oh
	TefPjixSIv+Mwx8g2blC428WxLEkU3fmzZYLP3AoGCQDlqsyCW6do9pdIOKvpBSb
	XP4/LQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrqvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:36:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16871511cf.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796034970; x=1796639770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPShps4jibsEdRsj7MrweBJPm5svt9Vaj/diODQVm/8=;
        b=jflEPOfnkwE3N8ytpglh6XfQSlzJqMVDM8tHxIe576ThoA76rM5Y65h7PXB8pBPLuP
         krJpiJZ52EKs1Pk5YIVyexbwA/dmuWza0zQLqIx1Nx2Hv1Xbc55duWWkGl7dFmW84Kl5
         0bYjVd9MzxegHMo6aAodkIUAqzqSP/GWz941wD/mZLhrneLUjBcY/0YXCDwjCVyBGtLx
         2LPLzuFqgzrOu38wgu1fTCp8s4b2hO+2cbcc85eR8O2rgiw7/mnehVUZQhQUreSCk3PX
         XqR7XSLAD3uW8i/u6vBi1fn2SA6PgejXB+EDVyNcNv1F4euSF1stL/HHhNHo+005NDv0
         KFpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034970; x=1796639770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPShps4jibsEdRsj7MrweBJPm5svt9Vaj/diODQVm/8=;
        b=g2UDwQzfloGnfkbmWBK6b8tpoWv7J646bRk75ESvDezq9xw1rLAj5BVRTx5mAwmQ6V
         QeuCKAOOkaOv1+2B2bP6PkKUq1ekvk7xvX5cRXoJcg1RGzGSrbWw2vfCPAi2ytMvMwY4
         9DJegfn5KiisuoRb8rYvFDhdR5byzC3VnMXRaH81pWizn9Y93gHITbYVuJvO9fOEflKY
         DftRXcwhIwjPdRYGWnWgjPf6ROArBVS1Rfu9Z9mv2rf5ckuRbHr296jogApXFvU5q0M9
         t8Al2E4MXlk8KWxY2OfQ/U1e+HMG9LaAGyVqKyYeqcl5E0WKJHg2KGs65hXEs0BSgLjs
         TlkQ==
X-Gm-Message-State: APuU4Z8mCYwpghCpvPRGTigU63UmAzkTrhgrhLj+rAf46XVyoyhmqzQ3
	SBO/Riq+5dpC0JWaqL8bqqiwGlyEru55aA1jU3Y3ZZdSPJUF/09K6t5GKD6/oGavJ55u7Q7PcMt
	SCTeCZCQm8ZOSMyvPH3OyklQy0aVAHfL5P07yR0RhrxEUyvPYhVn+TwgR9wxWsnSQ
X-Gm-Gg: AZFdTZe7Ng0hvFtJ+pqD63zYpS2dpEXxwgodfng/9u+UaK5TxqE8JjXi6QXZ0dkYwD2
	jjSJTrsVP/Ec6xad8SNlgaajXCZ0aQ753klMG2Q/ccRZlpsLGJIie8VDLK3JLW8cWYaPC/qhuer
	+bB7zX+wH3szkVtm8+jhyuLqoOXghXVAeWs7RYo7lQO02tBCHVK/kIqqp58ou1bA3d2+wdFBAPH
	hyJMbNgEhcw5Vx6/K85OKAa5MLjQkO+WIlm9Sha1/b+whIb/pPEjAm1YV4EdV3RHJugfOus0JBM
	imjjQEkcWIvuJwT4AdZPQUZH5Pf2BOTWRuZ36ZR+nYnrUy56nxRcAunKouI12YDhGI+0oJa+Mbs
	GNa/s9+v0AEKikIB9vz1mhAgTHMnvcDB4+h2Px87b1VGOQoKIx8gFDTi5fi35JLBBpS37Hf0=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4779303485a.3.1796034970025;
        Mon, 30 Nov 2026 02:36:10 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4779301085a.3.1796034969553;
        Mon, 30 Nov 2026 02:36:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1127624866b.37.2026.11.30.02.36.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:36:08 -0800 (PST)
Message-ID: <d7361762-db15-4405-a52f-5d1fea645e22@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:36:07 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add IMEM and IPA nodes
To: robertijtsma@gmail.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-ad57b1be7c70@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-2-ad57b1be7c70@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-2-ad57b1be7c70@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX26hJ0gVXvEkA
 r0bK7V4LzFCypqPZi2NDnVZ7LfesBpuW546+a2jOTL/GpX7NBvZpuav6IKdVdmDT/CEw6JcXMU7
 nfCBwtLV/4PYHKPPV4IHtzjiV5ZMIqs=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d519b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=Cv5zThHTH7dmnaF1FbQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Pq0ZboFG5pKA568FbEEA9BgsIyoRwHII
X-Proofpoint-GUID: Pq0ZboFG5pKA568FbEEA9BgsIyoRwHII
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX/va3uchKxRgs
 FPxxJ0/jJ4d/kogSECNawZPUzFdrPdhTuggtrgLoK64U3apsaExzT/8N+y/QKgM21t4sr8/00n7
 ggle7neVLLGBP2Ka2wekVceP1+LL6wa/qsr1QVCGEetW2IVIndEXWwidOGIBGKKZeeU567avlAZ
 MjsYV24kqE654W30eZ6nN2sYxfOJvB1nON/R3tXo3Q+zKc+2upKKukUoEW/RnARb45khXGTZmY5
 kwHI3iDnjuM0VHSnB21T6S7Forsz65PX0AwpY9OM+i3y9+kJw2G0F/n+SLJitX+6AkI57QH4OSb
 svIrl3I5moZ3iYgZNJkpdhXheMwEAoZOBF3o6H7mg5iHkNfMlmqZbs+DGuOfAE4taR1GUXlvwxh
 youV/xjN+LycFcRWSClFSJIA775+KLgGkUHL2EUnK/K0RvNViZXItypaZX3pJIM8oNJScPjksEL
 DpZS+r4BxXFLpo6G+Fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

On 11/26/26 2:39 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the on-chip SRAM (sram@14680000) node with the IPA modem-tables
> region and the disabled IPA v4.1 (ipa@1e40000) node to sc8180x.dtsi
> with its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 60 +++++++++++++++++++++++++++++++++++
>  1 file changed, 60 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e321..5d83734 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2253,6 +2253,51 @@ ufs_mem_phy: phy-wrapper@1d87000 {
>  			status = "disabled";
>  		};
>  
> +		ipa: ipa@1e40000 {
> +			compatible = "qcom,sc8180x-ipa";
> +			reg = <0x0 0x01e40000 0x0 0x7000>,
> +			      <0x0 0x01e47000 0x0 0x4000>,

sz=0x19000
> +			      <0x0 0x01e04000 0x0 0x2c000>;

sz=0x28000

[...]

> +			iommus = <&apps_smmu 0x520 0x0>,
> +				 <&apps_smmu 0x522 0x0>;

There's also 0x521 for the IPA<->WLAN stream but I'm not sure we
handle that..

otherwise lgtm

Konrad
