Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563136;
	b=tFPOzqHzAw05HB616bKVY7szh1g58iHBOZFu0GMmfNC509QesaS5InsDVavDmlODzX31
	 MIMYHqnhi2QZIZBCklIl8CxGIO7GglEIkX3Ri+ASNoSg16srsgtMpVCfZeQfkABiGD76O
	 FCLljz7aOixw69/8qB5UuhwnjAk1uuBjDNIr9ixSbnVM10Pffb+dnkWmGn9EHLcnkMqmC
	 lJc6PwvYLgaN4sbJ8ZMqu/TTHNRxV+Iz1cVBK74HkFBddKK4BjGpmSMod3FOeltyPYin+
	 vOms16L47pEKkBo0lleJM6CPUXr5wxJzUxpZJR0tezl6RHUx0LxUUs0ShC8M8khFyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
	b=n5b5l6dOpNpCDa5uCvq4ryWkSgFY+MWLy1JdkemiRcJix6yauGYAQ1FPeagcJsjKl4v1
	 LU4gzJ21DVWv4nYTBT112EWiVDwkQElczmpqQ7iLKiD/R34ZFha+v5xCs31OTwpagu4aK
	 VkYLLfyAoHeoxfR9EDmpssP1HefXtRv3TzEK8cUX0dhnORanJaceg5SfQfOVZv51cJspv
	 YbgCmmeXbJIX4rW0fUtsAsD0+3mmV2zTJ+5PSbJ5AsLaO+4VeY6MZMrnwRQj3soUdbD1p
	 3AIPlxa5KPI51hnN7iBVxihvc04xWGOv75DOt1GHF4MVyssCx32Ed16CshqqlVg8uRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396C7606A683
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu8Rb2097198
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4ZIVyzu7vZKXVl9Qo6E8GPEJ
	fAazA7ZFzLQDg8iL03w=; b=DU7YBUFLB19c0slZ2UrkEDP3W33KFFU++BisJe3g
	g4jfG8WThmgX7/ZT43sFwi88nzP0wA/NAsvHu3OY3kESDFh/q4jGGZrWrdSZBNhz
	ljylUN6AYjDH0kvtPWKOpHsG8h16kCCupcKFJqqfHUt7/fW5mL7GCanTAtkNM82h
	Lbc/ByUFVuweWPujpLOqeCOZRSOm9hO3p9Ggl0Ibx6g5uAc6t0chZ4DzxlR7JpHa
	rVYvsl6GA4darKFh6O+A0Vc/nDRlsF1NvE2psBFyPDwUPJDTpcxanNlRhPl8gSKi
	y9sOU4eBH6bQVArHGe/d0JuVIT6PkydY12kYtKoPVCEvxQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunur8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so184536985a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563134; x=1798167934; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=YL6FNnOgtobZK+NPkV47yWswcQu6jA/fIb+g1ttdNNS+okAnBHHW0TVJBRjx8vuejg
         JrB3PWxAMOcyKdGSajGyP0vCUHNOzxox4JFznA/ZFr7UFMSeKcxMJ+8Du4c/l4bqKFkq
         VvKbIZyNvJQiesaKebb9R+bkTA2wqlYfNydH3OVzbp8PlDBH+evpf47A+4+hr6WkHLQH
         SmmmOpQ1EZR5AS8UbacpFs2tf/MMmnn8zFq1UvjyVe25oqkiJTOHPcTv7a9u5WsT+psB
         5Tj5pq00XiZftjXktYC+rBcAxggDKflwMRTnxO51kT/sSzcIMDFD8BPIeoNQF5a+mqni
         SxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563134; x=1798167934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=WsmJb8QbX7BWH0IXI/AvvS4IIsWK4+DZCpvABE7MAQiCer9zW1UFFBCffNn/q45iZr
         i+wRCUkBS6FN6i4BD0evjZQBUrDbdDWoGfXpmUqmSiC/PdU97KlEnP4pm2NLIhpMhclZ
         SoM8sK7IhFLzbhiRYugXPR1dqjPjb9CmmcMT++Rr3eup+DtSyGpG87ZO8FJDo4FoMwPV
         vfIYS9ujdr3JxciQgd35FgehRnOto9GAorhS4wjDPHxCqfDmA9+NRUuqPcNb6jsp9lzr
         FtG9cIT2/K3M4mVgDBtImfYwLN8UYzPJzkX2LNL7Ww90ilDYxfMmne7PM8x1Zi6nJxrq
         U91A==
X-Forwarded-Encrypted: i=1; AL+hErF2WRYrjvKiOm5uMQrl2LnF5gozK1XHqyglKM1aAQUHcm5BlYNIlwjaNOyWG2bM332Di79fefEDEhKf@vger.kernel.org
X-Gm-Message-State: AB4q+uHUHjyVo1UmZjrrPPNBpIVQCLGgUo124hmRpQC0sk0FYvaBA6Xm
	vgqQtUFIMWlg7e9eUL8wLminV+5vqQ7j5FSCABvZlU5iitMyrGTAlK6G/MoEtLsYEKCzeBKeMMk
	8XNVsRmzUW2daBVIGBJHWeAU0TeqrnltksUADay8ge1VWKbcc+cZUzoE7Qe6wcjJI
X-Gm-Gg: AZFdTZd20VxTrdf1bEUpl143hUtounyiIUzMbBEI2KEknDQ3WsRjyVt9zFJ0CZiGQnD
	2udD+LQP/R4vq/I4H5Cz7eXPrOwzgOuU6GJxH+r7lEK2IPx9hCUgSQDrwtECzjKz36YwaAyegcr
	B11/QtBQJV51UzPdysPskM+Hv5NP0cfq1z/ezpnaO0u+fY59WzRQV9HIV7+KV/H4jWlATkMxd+9
	iBeWSvgiqOC9kwYuZSHVHFz9ZTEqwKJhlV4nfh1dJy9UIXBOC2tSuPogt6tIZuenbI7KTULEbIn
	90RtxVIRe2HSlyyeWPByhguf62lW8y/k7BgAAZyr5S53z/1BGjbjZndz/Q/czYpoHvsYmjK5Kun
	HP2HOZqyyysJ1/KX7kp+L2OCCSVDcU4VDgaP09NiTppMtxcqSmJSgzsHgRCamToNVO9U0HJNCOJ
	YEyZXw9Wu7aUdlkc7X7jW8OVEwJm8arq4HozTJQazyEyaxvYLjzA+yBiy12/xFu0P4ih2ssfVt
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578814585a.79.1797563134276;
        Thu, 17 Dec 2026 19:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578809385a.79.1797563133701;
        Thu, 17 Dec 2026 19:05:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm4910761fa.31.2026.12.17.19.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:05:31 -0800 (PST)
Date: Fri, 18 Dec 2026 05:05:28 +0200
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
Message-ID: <aySi-B5VE4TuSU1M@umbar.lan>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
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
In-Reply-To: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX4GJpeHwksdBl
 1KDzBpFHA6xFlm4xVyPPsGdev6dDFb5rEHPESe2z1sb1nAR4WAgjYvAuBBcB9ITTXXt8VQ6R+YD
 nADlLhLp5xJVsxGHxR/5TlPPk31155E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX79DBwdfDEKRo
 Li6jme7+/LIOCGqrxLnRwvl71QEp3us/ze6bcMbmtq4X7xsf7H1Jc5i/Bs5b+TJq1it9eNqIugR
 QsOH2xTqX6Mm4IIx3JD41NH1hvfJjmoGOWkxDj3uAq4UTrgrvrRfKODtZh9Txnm71J5GkBnRn3e
 iW6tlvMtsgm8R2XDCQJF1amPKb/icE7oF/JV7tPWGWJpQBiygduphgS4ZvBcYf9gRQYORe62dW7
 TE/yCl4AB3n0Mj1SORFgABV8yePdgKuzkRShMBUgyTuYGjSZQv/Rfk/QkwEVq/GsbKlptjx3BRj
 eiC6R7/7uWO/W5vVaBoosmeSi8Zq2HTiO1/MEt8J5C14+XTOEozxmcmpYD28ebgOfT+3hyJotJn
 MwwILkJV5egYPBnigNzKYGl1GZLhn5h5+w2qpWZDdQv+4iS9tCP1DybH2FKqfEey7hA7s/NchH0
 UwX5RqnWotrzi1ahgwg==
X-Proofpoint-GUID: htBIukNyMJDL2O2wOl34SU4SepSUN7Q9
X-Proofpoint-ORIG-GUID: htBIukNyMJDL2O2wOl34SU4SepSUN7Q9
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24a2ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VlkEdRcKNTlNkFRgawkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > The short-circuit handler is meant to restart the module up to ten
> > > times within a second and keep the outputs off after that. However the
> > > window start is moved to the time of every fault, so the handler only
> > > looks at the gap since the previous fault: occasional faults coming
> > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > and eventually turn the outputs off for good. On top of that the limit
> > > is checked with a '>' before the counter is incremented, allowing
> > > eleven restarts.
> > > 
> > > Start the window at the first fault only and stop at ten restarts.
> > 
> > This looks like a random fix that's mixed in with this series for some
> > reason, is there a dependency I'm missing?
> 
> Sorry for the confusion. The LCDB is used by this panel and it was a
> part of the series. You merged the version from v2, but later I checked
> the Sashiko comment and implemented the fix. I have been testing it with
> this panel, so for me it was easier to post it as a part of the series.
> If you prefer, I can send it separately.

And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
need to send another iteration.

-- 
With best wishes
Dmitry
