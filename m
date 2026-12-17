Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499709;
	b=SqyO0mNrfxzU5h/WIKIjNEFS0YrrmXCZzzqGt1Y1keNS8vb0DaL28UjNdIRBJBuABdxi
	 6qm5GjaBTTvJIKWY2/ouIR93yLUMCp/3uVkghaDleTWrlPGG/YQW/slJuRH+GtbhwSKl7
	 XGLFzexo33+hlgvih/8BydGdqWydeW7S5d+IAhO6qudX+stWJVvrG72ILWiaD8nATO2AW
	 PmYUX/ACJ/2PFO2jzCCKNyjLz7BFQfcxMNUY7wx0IIS+erNoyn4Gzkcz2Si59YhNxmy4X
	 p+aAgwXhMw5+6DxeAtwl/95gCWarZ4IPXBLaj8Qdj/Ri18/3Z/W9SSf0M4YGzy1h0Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
	b=KlBdwLm7B2/etVm0tZbNunqowohW0FQJR8k7Idc3EoZjSB49ZNJ7jVVdnqhn8dvjtCoj
	 o0FZOYQe1nKBSMAqfPCRFR1Yy4l1qiWUBFjO2C2r+bcP0Nv6Z/XvTMnwMPvZRtE2CM3rb
	 b9cDnsb5Gdy7OwKGXM7RtC0m4Lti2qW80XeDE4pVOLNq/e+EwHIDxUqzhEBsM43L7o+JQ
	 yP/wRPvu0OuXBfQBAzADfi8xSdJfjzzkU/y9UY30ZAvKUNN8KqiDasOg2ern3xMjP2VBI
	 kEvB0LIJXZZFl+reqGIeECc5Bcj0Afy4UrPWJLfmFAShSxJMbxuJm5jaFWaSNvFPo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6FA606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6FA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVwI3571631
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=; b=CvYXtAlKEtaOuigV
	hRC9b7p1o+VBLQL33QKkXnc4953SqAbj8ItAICz0DwDEK1ZENVyg7KKPQPEj5UP1
	l9hRZTqXSp4Qg9+sBPhJTOxTlShIXa4oQP7evJLO3P1wdRTIU61VSDBsHOciXinU
	5X+OtWMSpDuoDzmAjLLUpuqHdffj62HA3Xw/to3gO2nxJ6sKlU78ca0jI7vKzGtv
	IKh1BL2Bt03ii2CmWPywZobdGIr+Yo+m/6kLCwU19UvVI+8y8ip8/hhqO3oOwM4B
	vgS2ansyMT6rC43X0mahH29sjNNMmodCFCc6DlP468widOF069Yy3PiLAI/C03zz
	Mz5tkQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb643-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so708491cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499707; x=1798104507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=h4oDaAzSfZTHAJ7liN/jojlQbG+3vnIc7fb29Vb0xEYzDn0czHAjU8C4TwjZDggmx3
         rF/0iBbvfibJDGjc/ItTyI4L6X8SJ94bQQWDduPGC8K/EeKGx7kvA244QWhsi0P1SCFx
         nBH0Vj/CEMl2KD8G5BaPJINty4dq+JSqwtWIvN4ttjNOS5ndxUm3SMJwJmernrPY3my2
         aqu92595EjEdI+/04h1jejoB5Nx3Vw/K9TuCYq/Ej70MmKngirc9IdeTIs2aN/6this9
         BlgBAgqHTWgFJwg6ApN20u1Eugg2Y3ghUWUbAhwycKyMQTJ58aFADFmDfieaZjGu9bwl
         065Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499707; x=1798104507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=dYo3jYVe0bnTmAi9Nr1zagCeu2fVKWdqiX7jf95NqY4g1W3YiTM8SZvUE3KMF/d2m3
         VMlEFc7dB1rIlNBB8bMRuHJSfWI/Zya3nmQ12UiESOGsEH72H5uL3Uzy6G50hV5M8duE
         DOMqW+hz97ZV6vX+tG2OWtN0/uQ6BFV3YFsUD46ZrU2EQT8sRKBoZVReR2opK+M6TIaS
         X1+sxnE8egIBbNpJVcma+6Kqc/QuY5jido1ZHbmEsFfiaatbvAB+MIWCrAcADJm3EASD
         epnJ4cVeT3/xFHGRyVyUMgVxJJsgJgCdVKgUv6TPKuTi+BgoMOqpBkSmKUA8+/xi3AD3
         Fc7Q==
X-Forwarded-Encrypted: i=1; AL+hErGzj9gFOprmTmM8cisfdgHjRdQMzcn8OR59Aw/KdlnQ58iyLicR1r4sgyPeyQclDknxaDE3mi1EyW5b@vger.kernel.org
X-Gm-Message-State: AB4q+uFyR+46/5pXl2gXa0UjoN+V4VbbFayoW7ja7j314Udxgk5ROFBL
	PTxv05Y5ybtWFumf/G85A2c2PI3lFpWcJBT23rRjpHROq9lCyaVyemdbwm21yU9J+/UHpop03Yg
	4rYfkUqR8d4Da9HUy9/URYctvbC400GUcSeGvueov9KQFNQKqGbkH3a54GxjX6dlS
X-Gm-Gg: AZFdTZc0wc7FP47QpFEKEF68oDZaNYHF1jif7/GA6UAC2hkPQ5lroviYoaGsxTefWYb
	+yfd9jjBBgE0AidSFP/eOX0Ikqd3bsRUstH0KxNyf9FVJLWADcSerEtnYjnLIhb6NpfB75B+DYR
	lpe6eQPy2m8M1LHpZieFbjhF1qB5O/dE7WKexibmAPyfsD2Us2XlY0cqUUxwN5gbCtByyzHhYak
	o/C1IZvRpC0TDDY12c6AEPRetSwr5wc+KWjItMC0vpE2Oq4+pTTvO0SDbCwWpo1Hlb84USKoBU1
	VCpLAqP8+nAOGMGBQgTLKBjmiBVn9uTOXtfREBXtzU7oFtp62XsRJEo71RGhXo+/3uA37/o80V1
	zGrqDD1dhRf2yljlVsMISR48Re+Q40IAbsmKN1SWauuWybTP2roP8dcr5sE81giGm6NaktRCY5v
	MWstAXpw==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005681cf.0.1797499706718;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005351cf.0.1797499706184;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm26987366b.58.2026.12.17.01.28.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:25 -0800 (PST)
Message-ID: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:22 +0100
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
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lp0RfGlRPZ4446p4BjkXKXTTl0EA34T9
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23ab3b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Zr94wooNp8FjXh98CXkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX+gGEmoXVeIFm
 rzwcBAQIW5C9+ukYoo8/0wIlpfMviWh3OeIwRDNU0HjgSMbyIKqysYuEXkev64hI9lZtIUTL90+
 dyCzzg49Z+2D6xaXtk5MimJx4/iASjI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXynngrnJKvEf0
 S1YIal1ulUjO412HWF1Clh5j+8pbBQbAwvEW+yXUIAkgvVEskN2TS8jo9bG7e6vQunrHqpySCbG
 9p1EutjKzL5KkksLDg0MH7BOSjKyuqNQKFqvoWFQnwpwV7v+i4e5f+PhRbiDt1iuWNhqBERNcRl
 BKYrjnJ8349D9TDUgVGhvH+0dVayNF9/6mUGiduUkVi8oJ0vk5LV6za81ApwEHF4rf+os66SAJE
 w7/2f3/DB3M6FA9p5k7WUsOONLoUeBshXUV/7UfuuabWK6U+93ElGvyDC+chGMnWeMUogGnKoJ8
 xKubPHnz6It68/Kfq2z9fqPKZaUb8jGK1/xP/AResh7rjrmvnj30QkzvwhmVi5QqBzTGGEOfGop
 L6otxAwLGHqBt3taaLe7Vk/sifBQcdg+s4U+RkbeAQGFqru0nGX0aazGwoJOsSltsU2paroy041
 yjUV5gOYVYUT/vxMneQ==
X-Proofpoint-ORIG-GUID: lp0RfGlRPZ4446p4BjkXKXTTl0EA34T9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Unlike the rest of the A650 family, the A620 does not get its PDC set up
> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
> sequence, the RSC never acks the second power-up ("Unable to power on
> the GPU RSC") and the device hangs.
> 
> Program the sequence from the driver on A620. Like the downstream kgsl
> driver, also program the VRM command when cmd-db has a vrm.soc
> resource. Add adreno_is_a620() for the selection.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

The Sashiko comment claiming this write end up being inert on the
RPMH side is intriguing..

For a quick test, if you drop this commit, do you observe any
change in behavior?

Konrad
