Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563036;
	b=grrfiN9m6mnRsEHwZZVg/K1oz2U9Ut8J8eRDuXOQgEcjs/rVYhcNlaZiwwMn69pEscfJ
	 F1Ae6gIt0c19t7DrW8q0ZpKIj4TUE6KwHOVfIgB/kpDNh3ettWrcpHEWaXzhmc2uhZs2U
	 PjmvZF3zlzjXoD27KIpRgKI7UE6lRcMFV9wFTD86MGTaK9CVmIf45IOdKEHFHzo37xHYp
	 sesptvVTQCOsV2m1W99QN16/UDYHbXAJLFVS0n//7aJ+5je9D5Srwq5iMPAVpFAAuK9xE
	 K3Y5NJmt7mzlai5TP7oD9hhLf6Jcp+v7bo4dUhdlk/ZA6Ltlin1x3txjjvHOVjunr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
	b=I//F0Y2EAr+dpehoCNYTd63Qa4mLt9XfbJDg3lS7bn0u46+B3C9QAA4mydmI+D2X5Mun
	 ye3xZ3UeLMmyH0Y4+aMkVk4c/CJWnAe+vV91CeorVNiU7B5GevbEEe4IkDBx87e79eLvD
	 jt31ks6gnMD9U39PE0wCfOveGlsOuPyXYjO4uFKoKOCgPdRVLZ/b/9FeQbxhmvPzR6t8g
	 FWfOvz92YmC1FWA4zMeKmUNAw7ThqTF1PIDrKHDO0s+NqCve7eR2hLkjC6iBPjAzBRMJM
	 xn05zNYJxrKF3aHJSW8hh4PYx/KhCgxJGHEXfxqIj7x3tmlkfUS2kKeAL/VherOAXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWjU0xgN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3F4606A68D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3F4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWjU0xgN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1utXW710059
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
	6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
	qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
	QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
	Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
	UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
	K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5868h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so288275985a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563034; x=1798167834; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=JWjU0xgN9KaosesW7z8TNcWkVgyDHpoM1qwNLxnglvJfmWl4lhle5ckPjzHzCi9g2x
         5oOQYK6Z53XKZYp6QHMVTYaprS2Viw23F3fanqF3C8LzoExpSzqXa7cqWheESauZYuKw
         EbsGQTwf1yxu6y5dqPtBWT4S5jAsy0jOJD4uiW/t+Cu4C3N+2CiWrcXR/P+d5tukHQQL
         5d0PgovKPPBZUIXgTq3c6ddGulG3ojE/7y7gwkOYzPeKw8JgfzztiWaiv1c1Px8CPfcE
         C3slK2B/lCOeXDLMn2wfqz/JOgoJCczR0PMB/8g13aXD3D6jSuwOzzulv2rlYoKYaDkf
         HVVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563034; x=1798167834;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=Zt0WZm4yGAOosBXVkI3ABkaijOg1WTl6+fXq52/Y3QRazBF073qXx+taxILuSJ/eSk
         7SO+IMpA/3c0OEjaI+DAgH3N+LtGqMW2vpLEUvLYFm79Gn9Ge4H8chPpJlrGeqOebAfu
         Px5Ytlj627KQ0573ICL8VoKlkbLPfcNHbq4cABLEiTtPqh/BO+ulVY4kDuy27DOG7cxa
         79re9nMQc5XduX3c9o8gFwFuvhL3ZZXKoej0C1egP99vrwlFWw5B06OuSkGR/423twwV
         5YGBWTGUTarryTRs+Wjw5Ocs669LZ68u5gJUGxve4GkYp2QJxJyRDQwQbFu4nn+NOnE9
         kvYA==
X-Forwarded-Encrypted: i=1; AL+hErH2df52jIaR+TMOx+hdXrhz+etCcxkb9eUEuxUF/AZl+kDeewk/3c/pfjkBxCZzTD/aHrPJ/l8s2fh5@vger.kernel.org
X-Gm-Message-State: AB4q+uGek7tuhmvUkedTvYRttZVlIaiTSxVDI7dcmTUK3IZq98F2DVOp
	SXxtypsF4Amxmam/ueXoXq8XTgi+CYxHSYU3M+eKW6HWn1lIUDiLgn2c/hHVuij+iCt5LITlvi0
	finQpa1WUKD4+9b1YOB+ulXvtGiZuDGusapYI/BgNEReM6RJ1TgTPqTKpWgndMloH
X-Gm-Gg: AZFdTZecvTXFyor9aAglLZrayON4ltlgKeYEZC0Y//e0vr0cmgC57P2fI+kwk6y/4+6
	3ueZybYEYkI9a/ruzzQYMbcfvC5gYs983ez5BKMbTkWVBaKI+8Mksa8ldH+RcaehkXjTrr9nZFT
	T8OblgLgepm40uVJiposa2dezOMaLB5jh0HVW5GjOYZql6QOGsuIpO+/GUDeWgMYKyNpias/Qx3
	JoDgTPo1O67eKCU+1Zk+tML3OyfoEAZynRlIy7ROagTU3ZKoZqkect8G71HKO1Zoxjh7Gktxy6/
	HPNXvCO2Ub3y+t7jAas8MuijIPJ1G2tMGR/Za4Dt9B5OOAGzMlfB5yI/SU9rAfsrE4NtEdY+2Ed
	LJOmLR0klJR7VmOgNdA8JCXtoxNZ+K/jD8L8XR73IClWHG9D5HIt4YfyTeHyDwNkIy798aDOya4
	5VkEMQM2f5r7RgiiC+HN54/MM2yyNzElJ/EJhP2S6q65zNheBpahtv8h7BDkRWgUVA1YtKBj6Q
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201772285a.59.1797563033707;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201765885a.59.1797563033133;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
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
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX6s8AXLtJHRbp
 PpudPTPoqpOddvGEJJYECvit/xfxsIoz9iW7G0WZa6efzdrUJGoz8k/qiA5c6eHW2PKdPanzMbi
 eqtX9xVc5kOhbW+PcxF2YgtYKbzxkvvofQEzHrwvVCLo7Yr3GEIgAXZ8gYFkMtQSRxQ5tSgg1Ym
 cK3LvbbkmwFvURymBfLZE2LxUxdCietLNoNUOb6V4Dx/QeOZY8K92S9HsMDGAX2hGjeNmyqamSd
 pN8kAPJMRIHvMuXsU62yMWya1XbreqT0+BsvoWO5oZ79gXsk9i2Wla1mBQh8wvp1IS3HEAz+BNg
 KgpMeSi4iVGWdGMQlipapjgXpd9PfZZ5mzEw+kILsUsHEqDgGWDCdgq8yLlLzCaUt3IN2PtPc3C
 8klLlwl8U5UaeP8QGpG3FC31MBGeRBlBP8EJza7cvCAEJealFKGM59pSNTwH8YTwor9Vpyfk3nS
 fSchMgwGqM+6z1Mr1fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXyIauOcSshLOF
 WYDJzKwooxM1SpBgiSvCGYa0CMkd0iN9fZPrWjoeV2RqEvLgDtKkqr6QIXscKsmAUWe+p7I+Vmn
 NEq1O0gxkwZ0GkCnHMfp1mt0Ry+BRrU=
X-Proofpoint-ORIG-GUID: lVB9Zv0i2hl6eh1_WWSRWQm8-yZvki8I
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24a29b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: lVB9Zv0i2hl6eh1_WWSRWQm8-yZvki8I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
