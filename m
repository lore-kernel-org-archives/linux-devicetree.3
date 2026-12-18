Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632405;
	b=e1Cefy/zgCqn7Ld0o5VsKJRJopf3JCybAoYh4cOgbH2/iWKHcIXTw6e2kmTISSG6/VXf
	 9Ef+xBNnK9t/Hd07dYL2h3YhzW9M9AIrd9qFqn3O8r+YAIMXxbjJ51sC/pGQMneIbznEf
	 4T5Xq9ky6iGLTxiQSxhFZOl5wQcDk9ww05FMk7lK8Y570y55fTLVF6mL4xuB3jQDWx2iE
	 JmuLteqsrzskHe8D5/1haO4lnIxXzqktjwzCt0YxMte5ccJAyj/fvPQ+lvJCLgQ92s8aA
	 jwU4F8+lId0pPKKT/wQDEOk4aeAtx3jR6+MDTS4K9brfkIF1X4HyLruEwzDF4du8tOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
	b=O8gZ3c8322AiCsTuIXETbaPRafqnWdspx05NO9bL7ziDnEHtOZyoa96owWE1X2V3lNM0
	 l4NAgankoji7En61TZR5VO9FvpHXiB95ftwJqyoGb6IoyW3adzhzsyxq+OkiVc0MUkTy6
	 4be1VOlhOnn1AQ7CdYeGmSazt9LIY4qkBtD0a2VfloJkv0z9srer+7m7Xamecrkj2nGFE
	 rnIHE178XvM92e6kPEvADNI9Jh8ZduVnM790fl+GXBUWkdxmUeA30HVcY5uqnA1v1TIaU
	 s3PoDXB8q7zuerMjta6wSNtrXrSUab7GYU/95Ddoh5oTdYYzWHeZemEYUM1Azwkpd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B39606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B39606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQUFr2588402
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tPsXmmhm8be/kmFvGvbe1crH
	jWFDBgAGckXfq4F1D5A=; b=KX8XEyKtPBK1n19ZXFnzHjlZhbVDkWbRLY0SA0cA
	9W96pigxsSYcP3zO3l+dQuobNNq8TJIy+cJgdWcqKt5gPSGfzWA3eu7fXKKhzDax
	3zArd2kMJ2YXEstmqnY0k4CB+VAW3vnjvI+99fy8Ncq+XsXWgdfG1kaBrX5tEt7T
	qfAxhDpVHU8ErqfJuXR8Tn/Neopz0HPfRC5PmltQblrIpMSRoM/XpWrXfHfZuX4J
	GeKufmsI59pz9yimF0+CoAtgy9QfneVpjs4cm0tiU6akIOP3/tawIakvHUho3uUN
	lkyEooWQjZILb50moP7kgHRliDw7poQVI69U0OcJYGaX4A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3t4wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso318510685a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797632403; x=1798237203; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=LHHMAUOOyZP5XiD4APqsi1aUkIy2D5+uRAfdE4ORab12liHqTslkvt+eRAHNb1ZqTq
         zZ65xE+ddzknDMPQOFe5lvwTfcooX3Qb+byKvq6BMJljm7UScEn7RfFerDChwUoqh+9W
         RZYZmFdwbTQkfAzAobULj603Dym+wyoBp5z1vrx20CMtKXbx0Ev6wsk4/DL4qSjv2HCE
         B8KxfogHrTadXDEqjsboPTcS42NzAI1fjBMLp5QR0darD4Y8ZLVZOcb5CE8kG0gNugCg
         cndX/V3KGhr7ojAo5TN0Ok/gbH9uTcCPifgTDX47mXgVZ6fXSKSA6yaancGEYD/ZbWs+
         yYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632403; x=1798237203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=vtoyxnxlXelNuGWBWMfYr2bB6XdABpN/4uLchdj7qV2buWHcrCkEDPHUne0D2Eu7oS
         grwkulu5gXEtwjOyrUw+ZYREdTKo1gsLuUmwR+2+4yZ8MPVLVcY3BOALVRqheTYPb5L3
         D7QA9/l4NC+mdgvOLUfWR/NmM6zdFNhNNm1xOKuYBndaSA5/somrPqqaTZ1Psxvko7B1
         k8HWwM67c5M66x/lm0Y2Pd6NtGZpl5Ru6ydaXZqU6KdDF4Zl2o68D2EnvFvNkKWAgPHT
         I/UtFvi7QVxijmO9RrXZZt73WOdNq7rqpgtFo6bLgkPIOetcIRJezPElx17d7Ko1xDBc
         8ZMw==
X-Forwarded-Encrypted: i=1; AL+hErGiyv3eW/ZmNGhwrfI8c7pm/p+eV3rMu2tmC1e0xU7S18jdZywF8oMcmLGPiP7SDEqeFq4FrJGurZo/@vger.kernel.org
X-Gm-Message-State: AB4q+uFFAUefacLYb+wbSHZW2Hptv07xUfNg2SQTMATiOBY0e0nwUTTG
	/eJclYKORLt9sRP6oe5vBQktPYyI9JdATnZ1brRGPL5aoVeWYD5FmUoUy+QXXQ+BUJvZLaUDCxm
	dno4EV1sgpyyQ9vKhokgrHVXTKDqBa5lZrqhvifKcYVUSXb3usnFKX+COHy6mrfvy
X-Gm-Gg: AZFdTZc9o8xVxCT0BcNNb9iH7xrVrN6f9I0Upen5l1UH7bmFP9XWLvwp6grvQYA3U/W
	/Jy9lgc9wpLKidBWUKFvvMu92Rq33F8X2PAyLDyfLhHK3oKTXOig3O4ONONZNYuqkFPjAGLi9/l
	z3LL8pR0sXyLXcm2pLLC3cMBuNTrQ8GJA3VkiMRzDeJui8jAOSXIz4qPtbRhvlO/H0MEJbCFQR6
	BofVqjZZQiVi/NO07BAAu4X2N16y3XxOMPHMli8T0foqiLsyTRQKafg+61Gdag+GyHEPFhQeQz0
	H730uTOLEk0HPWnlDL88CPVgYJCGlOspidfMFtIydTLhTz0/cGeJqfypCgTCJDpQsdIf/HHNxJN
	a0XPa4lZNftML04u+Y+DgQaUqKqWU6WMsztT4lVpEQUgoKs0puq88SghKjpSyEjIPvoNq5z7YBe
	eg/KmUtVGxe9o3usXm/FpAHioT1HLNJATcXbejgjSdMGDMEolwghcSzzhV/7COYAgTx4LFg9uC
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249514285a.9.1797632403262;
        Fri, 18 Dec 2026 14:20:03 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249508085a.9.1797632402652;
        Fri, 18 Dec 2026 14:20:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b26280sm251631fa.3.2026.12.18.14.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:20:00 -0800 (PST)
Date: Sat, 19 Dec 2026 00:19:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
Message-ID: <k2zgfadvayzigwfxykupdjsvkpqdj7awuegtialkfjf2lpdey6@spjdkct3fxe2>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
 <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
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
In-Reply-To: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: ZIGLYQ1-mLvP0ctLHeVUfwVDL16BYu9x
X-Proofpoint-GUID: ZIGLYQ1-mLvP0ctLHeVUfwVDL16BYu9x
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25b194 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=fFcQeCwrpzcM5r6iWIsA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX6rjqzajmsh1B
 jYlMtO8SLul+dt2q5KRunLn4Su3wZRqkkNbdVJ5GDumG/tJZYnDaiqu7kSuP4L+kLfNpNYUTgf4
 i2C+Fp3YDQs4ncHlcfX01PWmbiROb88FhIlZT2S+IdV+7eSajYdynMzu2xh0LiUd11wA1Yd9Xwt
 waQkgl2Kdu71GfHjLfhiJo9lS2yvpXDBpgR8zwzaH+5GGzhdb5S3ScsUCbzmH2k/XIR8WmS/iKx
 hF9xHspRbXHfFzUFxvPei2Zkrq6JVGn9xCBgEtMK6UlcOPyeGSAQNlRLQJ6YKdNmdg2W72MXuZv
 dPIToSJwNZ/MBPh9dEXkVc0/p0ZjVaU0QmCDenSynH/2uwod5K+UkYduAMiiAJLXb2kHNl/JAZC
 q/zjalt658IMFJ2vHxiaTrOqdAUQJP9ckJwPDDACfW//ix8lQxa18QQqSQP9kECKQMhUtRnstZ1
 2lImmF/Kgq0q6ELSO2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfXyQnXNLXOUaX7
 zzA0FwtyAW0uXWlQHVO5hBMmkQi0eMoZPflUcMadwGKiM1hjY5dzc0cKCrx/clwAR2DHM+20E+W
 3WoqrCvGXr2Rrx1Uv3Vp/HAZaQ9LfUQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180088

On Thu, Dec 17, 2026 at 02:40:32PM +0100, Konrad Dybcio wrote:
> On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> > The video core clock tops out at 490 MHz instead of 520 MHz while
> > decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> > used on early (v2) MSM8996 silicon which was never used in the
> > commercial products. Both the video clock frequency table of the MMCC
> > driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> > and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> > MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> > voltage corners are voted for.
> > 
> > Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> > subcore clocks.
> > 
> > Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > index f1050d528957..6c5acce82a7b 100644
> > --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
> >  					  <&mmcc MMPLL5_PLL>;
> >  			assigned-clock-rates = <624000000>,
> >  					       <810000000>,
> > -					       <980000000>,
> > +					       <1040000000>,
> >  					       <960000000>,
> >  					       <825000000>;
> 
> Do we need this in the first place? Shouldn't we have a
> clk_alpha_pll_configure() (or similar, with the new driver desc
> stuff) do it at probe time?

We probably can. 

-- 
With best wishes
Dmitry
