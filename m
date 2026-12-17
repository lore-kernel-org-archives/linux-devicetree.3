Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517004;
	b=nHqHm0M8rSJ0SnpFGxHRk9dBp/dj4RKIIQxw4RCLSlWCePhDK2ACL1cCXBPp3wTlX5yA
	 7MugRpgAYLRgljujqjoZZJDyT3th1/Lnv78/gYB/Fwv/CGS3Ah3geYfVAOHNDUU2wASGk
	 1EO7omxbhhMAbTMkF44k8raCN47FtOlGTS3DRZoZoYNkT5C3Y/fH0OlDIHX0rEHYCf7LP
	 1SOvHfaPXi1GAZ3kbR3YNdmWGXtGAGFfDmOM4xhRZWBvWzqWdJC0j9AcMDTYalqkO3+aU
	 K9kUdURDuX0bbjbicy37iJmc6CC2jSc4HWdzvmR6WLa7EZ2tuomU8+wdLuaQ+5NYUkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
	b=QgdJrVoD0zLkzysbuLeXH2hAtxbzC7ZWMwGDgXnFURvtmVYnzp/zj5jWie3ePtJNZgNu
	 TWp3sl7g+imoihfGVBPE4XLYu5ytJBWYK9CXizoyMGRvvaVBICnUms62KMWDue0f1WgEs
	 FmpjyS6M5PhxvMKs3fLHA8gxL986pfU/Il1xifK+Eq1bVtNZMG6YxmheQ5ZZYNCwuJ7vp
	 /o87IMraa+2Y7sLLVx67t1Fgns+Z3zJZm9F6FDxxEEkPHePOxGkGAY8uarlEymV8YXMmQ
	 hFelAriTGifr01za1b1wJpKMosvFlG2J2qimjXQyL2UmIfKZUrqEEx4Hbmzuq+YN5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vtfk8fLK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4vK59xO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF769606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF769606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vtfk8fLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4vK59xO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVqI392394
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KOW8qe2K9/zvpwcrKU+YQBwe
	/sOzjOgDVcyvXu1DDF4=; b=Vtfk8fLKKwsFZPYhB40wvecbmybpo2VUJxKoi9PR
	IpaLtqDlZ09skYkH6nJqtRpumGPFXxotIquBslOtl3TyDCgyg/zu+nxPM0gDY4WI
	1NUCzosFwtSdnB1r9ddZU7/p7MuIexdPbli805oqrvj1aw57FBsl7ZifgX6+AfeE
	+eU9NO1IGH2MmwEmFBDAzfJ7qT3gw+TEh26+Whvpx/mlWJ62NYe5ep4M0tVEbf+X
	77eCts5b5nmYLYqZzHMzVPIS+WDo4x77lJFOrD8jCKcsaa6JtQo18uZdgHRsIhkk
	5QVTzBoywje+3dVca2k5t6HA68mpKXY3wD4BTcE0ialtxQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunruhn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:16:42 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db29d66e9eso40675137.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517002; x=1798121802; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=c4vK59xOfyu2CZFIunIKFZC48K7uvdYMGMSqnFEQZKZTLsO9jbhlR9Mn0gx5W2c3dX
         VPIfMtqyzTD9jhz13fIYnazkhDm+6hYbjcb15pRiowaBmc6BqZLFNa/mq2VY3H/TT5Cr
         miMG8YpUgQwk5iFZ70R1lbqw4nH+yIbJc8Ao2KjsVUZ+02Lfxp16f6WtGMguvYk/F6f2
         wD6ziMXun1kD8NmmilsIGxjZGQCZrNs6YJEUwHLZtm/xZTsM3cDh4l4TcOlda+bSBWwL
         XpCj8dli+YQTKQfLu3BnOIHYrac+Yx7qtjKaYaAN/J2JWiarfzltwVOKHUZ/ZMv6SmDL
         1JDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517002; x=1798121802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=0cmD7Snl95fbPf/BGpH1JwBS7xFQW3gOCo49E0Bv3ObZ3rLKsVYUnAxKT6M1TroitP
         w7W8+K/ExHYlhRKT3esFy7+dmgDLQ+mATr4/r29pMNONtmJrLIXBtDvUx3pQXD1QFx7X
         cH8tVqnaemg6U+DTaCoW4V4+W0+d+dLhh8/k7Xvo7wQYsp6t3BJLz7lfaFmhPYdO687L
         2Ab3Qz8tEz0VsrCuO0sqzoryou9PUMiOAZO+YfFkYoSbTcpIirDH255Az97R1GhoRwOm
         iYjfEqDa9JEg8TDI8XEDwgcSSEa2/Eq4oNaFBSrRRHQErz3ZbX64WNoen6CxLfRL3S9w
         Ta3Q==
X-Forwarded-Encrypted: i=1; AL+hErFx1NYuJ1Wu5iHvpn9ZGYdC8jFODiRC+OxigRMon2zc2wZLgP+HpTCBAZzAAhalKNDKjG0YkN9kkfwk@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Ler1CxGW38CYKgexrKzRPK+Mv9XY4l04h7KGBGMUKIZ2GadQ
	j/5rgZB69VOLyc8a6QI/b8zLFN4ycszx+JSSnxUJtr0UZR4ooPmVJ0XsFtTGHWb1DrDqvOAdj4F
	8Gq7GCLJ+H24U3R3lO2eEd9q0fQCNBOWsgIj/kxyOFqAbB2tfoFMKpufUO12BR/hz
X-Gm-Gg: AZFdTZe3tTx12uc3LLWek6Y7GjDSJURM4t5bxTPmbeYvN1ohTUOIjKQJfpcniqmoXc0
	f6KLXhIkxtUED5HZsWeTvORoJgrLquRwg/c6JgBZijbvyjEYMzoQ3lYLA0rXC33kcwRV/jL+bfZ
	1HfpMKUvgMOOWgRtNBsgt/t0R3uomTwlq2Dp4K0tOqrYtVANugLd69+FlXKRGXVJa/4tWs98iQI
	j3lHijJ4x7eqGEycLDKdO6GEqTp89XLh+Ph4xFE3Zy3bmwkbBZL2/B7yyAZ4UpB7rWwzaH8R4yB
	RivCsCI9K3SuAA5qAn8wRCBSXXsmuTJZukNrCF9e0xBHLrss2RwJOGEc1RFySGYFdfenGK+BUlh
	I6eoQwg1IscQVmer6+1Eb/47zt3a69W+R7z8msRlETZqwsM/9ODvzdGLlWEWaDpIPfAwGeg9x3q
	ax
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr468046137.7.1797517001025;
        Thu, 17 Dec 2026 06:16:41 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr467917137.7.1797517000178;
        Thu, 17 Dec 2026 06:16:40 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm258154755e9.10.2026.12.17.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:39 -0800 (PST)
Date: Thu, 17 Dec 2026 16:16:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
Message-ID: <uznku6uff2c7amu2bmy4ig6xb52ugbjh7hz2wuks3ycjjs6dnw@glplo4rlgqc4>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX2xv7jS6jBntG
 IBna9uHjN8w++RPDesRC6WRPRjW7vXT6isGCN2yUeS3Tf5RZLXixv2j5P9JrR3PtKu6AQwmYyWq
 qGzPoJvrRJIB5GjPLnRvAuwpLU6EFYE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX+4RlZwvDS0fB
 0uliMYcmUSX//EG7wz2X4uQsqe6h3CKJ3IsNiCsL7PBxfO6Csl2QiSpeLtEgHgs9xCLXK6ELoeC
 HEat4SSEkhjVhysUJ5lLx3gdF+/vcOohXvsqnuOyVKtlT+DJQ6+Q/RZtXbupZnQOBR7GTCVPYfW
 c57X2tnDLI85sk+lVzek44FHbtpOoDOaC/IoZw6CpzEH2SXoGigs0+LXROtmjMTNRslhuzppmx8
 ZoBIwddKa2Fkcw0F091MIwPdrSk56qj915/STG2vSHfaUEVqP8KdqOmlZ+sVKFkaHp+hNr1U8FQ
 1kMqJmRdLGsZPX+gB8YIM02mo8Q+nc8y6/NxXrDuuPLmMWBsRnmJ3BJDbNeGZHbOZ8sdW3xGdl6
 Y8R790BMNsMjH//KFlRY98GNxE/CBo6T2r16+w5kVWw3jKx34ZvBO34rqOd6Jr49JRt9Tce/kcH
 XtKtD2cMBvJ2M1vVVhg==
X-Proofpoint-GUID: 4tqMiXBnLoPA6TzVEn3PKdHIkNikSGQP
X-Proofpoint-ORIG-GUID: 4tqMiXBnLoPA6TzVEn3PKdHIkNikSGQP
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23eeca cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:44, Dmitry Baryshkov wrote:
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
