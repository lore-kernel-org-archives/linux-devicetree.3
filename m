Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985320;
	b=Y3ZT6kk6RBwchZiSyVHctO3T+RabncGrzXWWQPi6rk1wz2dIzMzscLtGZCKyh1pZHnzJ
	 nt4hM0cGwIBEcN9Ogtu0NnsZz9wL56RakTtR75pmVFOY69jZuINQbqyUaZc3SpaODGd6T
	 Dcr+V5wa7yklzY9H/BawZt5fevW54v/a8nv9zjeQzHbJJQxs+hoRYqe6Srh5o7iqK4c1X
	 7RJz2/zbm/7vxQDk/nJTQKjofFvikFEa3dwf+z3YM+J9Otw8f4U6XnNaQM7ymabauuvqG
	 cna4INNcnjkq54wromJXcjLI6mI1fzPMl/Az4NPf3Lq8hfrF5rpFPbCinjjQ6Im3n2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
	b=onYMMoigIgMQnJLPhGEs6H42XIM74tO9i7SRgS23cVZyotorguORJH4f/mWkGyAG2XMb
	 gLKeamzs+eWIsCrVZMwta1zl3lf+9puRCrH1+M5M5afV/PF52VqGCh08Oh9wgqjlS2cYj
	 x/iCKsl1eG+zwYyQGgUIvXqMLTAr9vbwLh3VRLScQkPZYZl+OKHUIbgKMJGiYDcu3lJig
	 ADKCChY2LKoLzDNxiEPqvlIJL7x4xHiBTEzlsxMgVkwIExXiG66rgNN5PI6tw4gJpp8+S
	 laa6RYaEsUWB9W00qpMvfinDjMOqbkNYQHYEol9/ooLOI4cW7F5dAAlep88uTQm58YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82702606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82702606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p70D130772
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:35:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=; b=L0iqDWfwtfk1FyUu
	xNdLPtQgqhZyL7AoPpovOjbkWv1XDVAG9HC7nRP9WFLJQ88xk+KbD60zcNuqscoS
	60zyAY1Z7kfkUJig3FBtLqCCDx/cMZc7hCdGLyZ+rDz5zqW2n9ZKSxrwUhK9mabY
	mLuzuNlUrCwo5YHfkoY8uyO38LdqcT0Fs13Y0nmX9W/3Z1iUoVR1r9tu88vkG+YS
	HPXmbgUo+xC1dFPbvMITIEADYPWV+kOXUeTUitjS53Day2zvhxa56eToP2H55bjG
	u0dpKPynkZhJKh6+23NIrJXvvZBe2J4fo77ib38e1+FB2ijKXofB4XmlLLRCPZnu
	TEHb9w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gwc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92110774491so606786d6.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985318; x=1797590118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=RLvsuRs2xL/az9lWelqHy8G1cx1jfSLLpbcu4xqVVpwGf9pGmf4s/Or5m8+4u1TPmC
         Cttxhso4JziPRy43OjPV/TSrm7eSQZLmhlCak5c035wpJ8AyVS4+qOvP16JqSEbMHwzk
         cq7B6tcKr4m7v8Hq2hyhhofwvXEeX8756yyabE7pgIwXda4nvT3xtEBy4ePaV+JIkxXU
         OJAcra4+b+jVnA/GevivYchf8Ac6wzwW/GqiO0Xjqlf/uicTU2UKQAXU/OhdGtZzjXrn
         A66e/J7IEAQ/389iFjLhjov4yv5FLPFbvLupQdfj9DlderQlL9FjDzMTC4dRUQiZ2WBV
         686A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985318; x=1797590118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=ij4pI4nNAfbY8ECosEOZqTT5Wf5jgnO+TYOvnpvflyZk+evweRYJCDsPykf+JT58b+
         1WZrynIB7QUrCOjQRy113Qd7e/lp744G3TPCQI8VIz1gEYUih59UdNkl+/bpbr4bpbra
         nagBPsf9A3+Rdrz9ZoMwXK4evUpbDKlUiZ6gPaPldhEblKSa3NgHIfDwJYfl/VoM28WF
         bbW1qR/IyfHlemYGk7lVpsiTR5ZuNtr5+Ial6KgeMzwDxiOJ0Q6Uo+r9xaUfoqkVF3Fq
         7/N7o7WFIhSOgR4PLT0WWbv93s+TeUObYUJdfRA2Bnyno5c8jYEaXf3uBK9Prq+YyGYF
         BR/Q==
X-Gm-Message-State: APuU4Z9eSV0Ua90Tn5cCe9fmADUPdyjQ04TelVtUB32bfk/1argX2fRz
	F/2TA8xxiz2g3ooGUmHRq538L+T8MACDipyNzjlypkg/SKOPbP5+1+AtODjVNOkn73hmYsHx9h7
	o3D8qbCClocHccMvm+O9UkFVmtzd7SkGbTgHkza5ZBmsa3Ba5TmrA61DmJ44UzMyA
X-Gm-Gg: AZFdTZfcprhsAFr/ZXnbmt8cBLZs1fOFoGWPvvc4UEakuPN6VnhAHPQigW73cuSz01i
	w7qd8SD5B2oYcTf1M5g8KWna9XRIvl160KQtBZiaoTldB7h+AuK2wx04dl+0yVK5baFfSigfIJh
	/eXpp/VTgmztwSnX8uln2f2oJFWGytDzZxwULWujcP1qoH0h4HZuqUbwQpByGBtCBDpFnTdrf45
	LLnHGbvCtmfwUeQ2XUZjkxTT0NmEo4bx0u+ztnD0s92680Tgz3FErd9xuGqjkCPbOXJj6zGz1m7
	5+Iy+pghY2fxF4U4iLYkx/A0IkbMtuYHNmMKCA7Dh4P9SnCei4YF0uwRIQsSh4IryhOPswqMO7J
	hZvO0q1SnPf6R+UrimhB8/iazwFN9dkGcCPGjP0tdIO2Bcg0YhABZRVmzxPs+uuGZuJKf8PQ=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41995096d6.5.1796985318355;
        Fri, 11 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41994666d6.5.1796985317890;
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm65548766b.44.2026.12.11.02.35.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:15 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1Teh4pXHcoLI
 FC54hlGEoV0A4yYgf/sQHIiRzsN54vPle29dWCM2E4rtqS7TCctoAU3SxUSNluDpER68TdrPQxj
 wAzz6U+uZ/iMpursAxcHjthN+F14Ge+ZOn4ia1ZX48mOcoF08/2vtNZEFnd3WJbXEx44/1ggSMz
 98bzWbmI+mas7uN4Sc7poo0WXc07yQJGcukbRumfZAPWOsHbHjl3zNtjerVUabfvjK8YAVUUdmf
 64qzZUdAcb2IqY+CT7t3N/f/LfLHveh7+TgzMpGdXP8XoKFuDzV6TSo+vYzXnoy1OLoNxQnRI4w
 Q9RfFUMLwebGb+ef1rDdv0hOM+R+VEo/aIOhBoHgN0afEFgSWSbT0Wcw3lXPdxICjmX2LmOPjkX
 Jxn+X/CezHX5rZcaoHIS/deNDRONe0LbQeJYFb++Ooi9Hqud1xC2HrDPUjtMES0oj9xaZCSk60z
 t9xZD5kPhSBtS+0BR3w==
X-Proofpoint-ORIG-GUID: v-O56mRk1dVaRPGu_eDAlHTweazg4CvT
X-Proofpoint-GUID: v-O56mRk1dVaRPGu_eDAlHTweazg4CvT
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd1e7 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pmH0eLSRch3y0TGSWkgA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX+uCE2bSoz+aw
 mIqZlrVLPnQ7P/z3iPcI3oQcUw9BGBouf/g7fKYSEwYazfwCI99izz834bbYWaRRb53lLGoGxG0
 5afXA42Yu/wc7Qd1ZVhhWD8VuAcju0Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.
> On SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, which belongs to the second MDSS core domain
> that dispcc describes with its own GDSC (mdss_int2_gdsc) and its own
> clock family (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).
> 
> Allow the resets property to list one or two resets, keeping the MDSS
> core reset as the first entry so that existing device trees describing
> a single reset remain valid.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
>  2 files changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
>  
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: MDSS core INT2 interrupt controller reset

I'm not sure the INT here means 'interrupt controller'.. Dmitry?

Konrad
