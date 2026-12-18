Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563591;
	b=M1A8UDdo2bx1Kxo6UynuQe7ALwmOXqB8A2RevFbEASvG+NDPbZSnHSkt+0KT4j/By595
	 sHuOoA1q3qTi91wiIxZ5cfx2NhKw3UA0jE+NZaO5Cf9m7RtJX1xqNGdZGvvBDlkqkuSAk
	 /Q4z4C5PhGei4Lt2Lb6DKFmUHKUWkyOK7PQJzGJ0D39g9ufXHH6xyKD/WfQb+w0iQnfVQ
	 W0nnjpiNgA52/qe5NP5Wk03N0wKYwI7y/9qLtMYhQ9ZqADYwNfOJPfGi2Bf2O8T34A3e/
	 bGGh8zUL+bNtuyQNX4zHAcuP/bHGHJIIhjhvoPuownkcnnLflJGcL0jhPBOaaETOGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
	b=wugJ1XvsMNyZNQwCDix2jFbSdqJChP6YyjwIaQ4eP1tnwRKQ6f4+mD34pxWt8QeJ71F6
	 vO401DnPGQflB9/HQsqwO4RW5bzlu+sG7LxaU8ZCHj7/rfmDDJWvYc7VWid/q5qhfQmzN
	 vgCqAG0qjjjkjHFhev737dvDpd1o+SjVlalMW0ux3Na7KzShlh5IZaSQsXtvR3q88c8hI
	 cY4Pjcq9BowkvPIPYpUTAcnGDxaBQmK6aIS7+UJ+5hqkULzwuqncP0NLMzlp2exATSj2t
	 sBZLLCqv4QpXvYpQCcQRYKVYhFzmLPIbquf2WYRrumv9jObzmfUZlcsG0kM3w2iywtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF70D606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF70D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu06U811045
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
	aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
	phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
	BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
	L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
	FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
	jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6av5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921161ab1a2so5772816d6.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=S3muaglyLOjezTuDYMDQeL2hxbBFPr+b2qpKtkvT2YuZyYCwrYRCJ92grOzV/pFbIE
         XzjKhVaiCgIibAUlu7LiYMqrqS2XRxiewvgpKEZ50oXcFpaPIeeWbXNZ3/JL0PkPuO0Y
         luqFbwHO62EOPuli6cK7AZQYLdfQoPC36jBbABeSiTEfcx1Al7+6BH1CWvsmc3p/Adqc
         uevnVOnzatU56Wn+/Le3fbJlXuhqARdQZUNWJEvv7XDP04JjPKS/RR9ce1Jg3bK8LhIF
         e73HbkOVuZWs4z1wzoBoLW/ate141OrMCii9HkZGea2Qaw5vdc1fclK3Y6zcPCQiNEto
         lV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563584; x=1798168384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=gzvqv0BWg3rC0VEg4zcwYmNteznxCXGSYhYQoykAAF3/YvU3BHppX/UPn1RZMRaVj/
         tTbyUzaxE2FBVGtF0r+A4SEFkUnideO7X7tJtz9tbyfhKuYjhUvNVaGqDH4E+5R7RZ3V
         v/gzIhw676ZVO9YvyEJtmapuQsNVU3VmDzTk9tkB4mmxbNbDs8vJNZzjvMF7BK5GPUXt
         PVLXQHkgVkuD7OkMb9nipm9Ha9AS7jwbYdSP3pLRmWA0szUsScmKQg4dp0uk689tQkwA
         z5f/6plUFM8xdc5+5wq1mcDx2kmwQT+uI1jOeBr14Wodm+Jylf0+OLG5NRnrveTfqWGL
         iYoA==
X-Forwarded-Encrypted: i=1; AL+hErHnw6vXfnI7XzkVDBzWY1UCAEEpWyIrL58gfD7MYALlKjjjaCSxG2ZFjUygFufuJO3PHnoSkZN7to+2@vger.kernel.org
X-Gm-Message-State: AB4q+uHDApklFbcFHNU0zIovxnP5uGZYZN6dFCLnlN8PUwiohh00ZQ26
	FaNNofjlErLZvpb0jgr4brB16EHauEue5O74GduGuiYl0hcXf/bk7IYQQEqmOUMMjVXrxkQGotP
	iKThsjH3Gif7hq28zGqO8oUE8p0z86EckuhlRHqytGdgixb7t0XomGrtJhp6RyFeX
X-Gm-Gg: AZFdTZckQNRMFjb1oqDWPWkKn8Pj2AdB9h/5EkrgQA/bJYVLF6ebHBR1e7c0Rdk6iKL
	J+LIU1RDtmV4nuIBB9Kicl+lJ2fW4cOqNj2pPBqOAzF77/jy6i4hrPJ64IQ4P5VxgSZxodoDY/m
	KPiDipCMfxxlYWN0irXmXSYab88FO6OW27p+yJLQd13j8P80Hw7YvyxPg4AllH6lF71nt+eSvnM
	8um8hw56unzkZixMtQskMHLWQ8Ysx6q+4q1cUT4CNmb1L4B3TuO9G1fR9FeMGviCto3BRzJGyaM
	VrRMR6o3wU5fqq5PiJq6ALMlIBwlCb+e+T3atuLtrur4NkQYGoDsA1krJyrQN9T4VJJGW9bybd2
	Wtz/dnjq8it7xnzsKMy7+pxfMC9F4o5vBMIS/kBxJamDzpog1C4sZvH5Cie4uITV/EDQZZ1pXtf
	3TsVyAsXC453fi1Spk/HbKmGMYkYOjCnv5dP1jimCn7BfsF58xoYHvEaULwpQonGjN+REXONDM
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106806d6.26.1797563584087;
        Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495;
        Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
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
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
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
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfXxgMhCOcCJQGW
 hTm3IXl46TG5L9vvgqtZvjzwmDbbvnvKSwKhZ2SQqIh39dNcjk9Akq47oZskNJ/8lC0wmoIpoxw
 etELgvmvJdFDiJERA0RRdMvpDyP2iJJ2N2Gp4vwmiyXt3b8wCHI6WVOuu9YT/YiSjAZ8OE+b+0w
 VMF7txICuCIVc1sqhchKdfcOnGlfr7rGB5YrbKB748puobPVBD7mPzTz3VR6ZXfiwRaZbdsbhIv
 9kUHTTa+yd80ZkgHT4uU7y13GoYknIU2jdGLWj4m+9l4VYJhXtcFvo4EkzZ0GPMY7lMo6KlamJz
 ni8aW4EIGBLY7eO59ue41npp/8DagaTrKo6LL4ChBlJ1jn1x2T2OcOJ8iGcW5DO47tH0Xn4krI4
 3gYtoQm/SsoAQeeByMyHx6KBaULQ8ETN/X2zrTUe5RK9HNJUP1jUWEniCbSDi97cI0Lyk0+WBX2
 8Li1Wg/0FuQisCVWSqA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX8X2pP7zh2GGW
 iPcow6iEMGMVFzHkIREG9h+zY7HpFoMmrsOJCX1/QW/w4dbMIVAIxcvQE7x12gcIa0pXejEkhVp
 /YSF8umm9iwq7v+9T7BHyy8UFhDgjpI=
X-Proofpoint-ORIG-GUID: Jc7BVl5DxLm7yteMjrGB3UJb1NBHu2EP
X-Proofpoint-GUID: Jc7BVl5DxLm7yteMjrGB3UJb1NBHu2EP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180012

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
