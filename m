Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=2R7ZsK/jwPzjgRgeKhVOX5zZndWOLMuYdLD+I3tRYh8A/tcdoTJzqIA74SzBnQ+ryaBm
	 ujAwHuRkhnoL3XW1iRDBKy2MI7o0LNzJOuD9Enu/ba8ZK0fBaOXN1Kf8Da5HjWZm8r7K3
	 lLi2C58b7hxwsyEmkl2Fn+flXmhdwdCGyAr/HKPIKggHM7pmFkNT5riruLTH18NFUV4pQ
	 2zYZsRLgoNEZdpyrIImXggeezGqxwCOk40Zb+bjSOPuAyNbqh+V96t0J8mCY3NvL7LLDo
	 7Qj+umFJf7ELfIHuW3ifz6YxLFDkND91EVxwcr0blIoh/icOc/UpFr1GnaGvsOM7X5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=ltw00fyIbucxeHywgGgqd34wOL1xQ1YDbDPLHourugeLVB2OikzRaK1Tn5Egiylanx7M
	 1TJlzBczVavb4ue7ZCE0yGq08Av0UyvfYhfbR1EkPW4tjj+b+VVMzcwJ/yIKY1hHhR7mi
	 pxSIQCnJXIeHM3/7qFzXw4kq3skgga2w1nHPd/+FXQ1CIZa0qoQ3xU5h+UyB7pzU0P+kq
	 cvMbi26xKB6uzfuKsWSrre2/4C3de+4aSBQP99IT30pXU7exvKk0Qd4LUSYpS+cyIzoKk
	 y84XpvxC48A2nGnDHwiilrP+EW2FepFKVlsF6eQbK/XGtNMJouaHXVj5l9cemZ/7qqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D78B606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D78B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLDZWH1043178
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrv8ya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so813224385a.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dsB2aogIl26TQWuZ4Pwj9ckhrAys0+oSnaKFNQPgGZoLgQF+DCgtzHESE4NRncOB42
         CRsIdSqE7CwnS3x3tRupYtGUdxJtsRTGXdO80y4+F/+Ej8rlpGGLqDCOqmK8l8nub1PX
         5MHRbVOiW6POqCzKdJDtkvFmT1FoZfSiGbIeR9/B+EFxQGssOYZternDfez+M83At2Ul
         NwVSXfqbJT2hQyBJrvZJ39UugH0zCQB1wsy2ySbtPQQLDPWOx9imcLV7BwXNzLHU0N4X
         1dC9nzQKx2+ge9n0urM0qeyg7GeLwuDy+M4swA+cI6lWEkSvS9dtwNT/iyCnkUbwrdnT
         bFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=BG0w58qfuAI1v7jfOn+8N6NbcKFbdm4ovM58ZD32Lhh6k3d01CmLHBykZqjZPKWKe8
         7nAZHohaJjVvZYUV88Zwe34ee6vEjs+hIx5+2KgbILh4SA9youjLKvl7K+NJ4kJT7XyS
         xcU2p+MzELh9JxpMGlj2IWq4gtpbFA99E53kxf9tmjfxJ7t3iiioukIxe2DIXu5IpAQE
         ZRMwgscVc1do/gV0V2TXStMxH0/mqMFuKtaR6zMDBH/DFq3MP+BTU92YrwYERFLACvK3
         z39R54dsw5zR4hb01zgykqTsVFp9viIw8PeOCgP8bu+B7m2TH9s0byrvKb6uz/93spBi
         FW6g==
X-Forwarded-Encrypted: i=1; AL+hErECNbOVLqn92sNSGmpfFZjH7aMyR16ih4K9SCscUtBp0Klvk5887catoJwVaJSxJDq8nE/hUBpTCMeB@vger.kernel.org
X-Gm-Message-State: AB4q+uGRrGMkbOAO9rJvhTunVvrjLWoOYnapyyE3MO2oQr5DBcm7j7KH
	5r/pMvvIU0sMKDQqUMNfnFsL70hMpXaHxNl7+xNs4o9zKH87fPqaJiAD5pQJ1sXnGfdCMBqj/K7
	3UDYf6VdjkPian6bzTh7caKSaUaEbFmONng3ghuV9mIUk37AVwLAuPLXcjlDqSi6c
X-Gm-Gg: AZFdTZeORhijuWqH12jIxkfobpx2y0x0BvLSG7z4xOJU+NHnYuqAdXpz7yuiKRKbxNs
	c9DcEHpQ/4cOBDbWwXcwnGBxa4WDYhmurxP3vRodjzzrb7B03D94bdBl+WGMW6qw5unotr5ENv6
	fPYf3e32UsnjJtBkPE9h5X13spedqrb8bS/K7pOCnwZy+aMOJJOXOXSHHWBBWrSTleTXWbdKu9C
	OrWlqtQAbnun8FHRU/1qWqEYPYJMnBYUQV0ZV9qiMd2DaHcbBZJFhPZI4AqwKwCFkHQUqXZPgxM
	ZmAKxaPYJiYArEp5rgY6Kwwq36w6cOL5La+dVREVt5jTZP2ERwxq8MNx76ngwpg/MuQwQpf9efR
	k3I2SGphVF7/M2f5Xkrakw1ZE8kveyqWcqAD3Weg94yRe02MUJMdlUF+ZriF/mHn05eVSnC1aYg
	aWz1pqCzRozGoCDMTEXCENfv5lAiu+HNz6AR8MiZ8A+D6QHy/EiNmOcCJe3uxE5PjXhHp/mQmL
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917169485a.78.1797811582324;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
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
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX8Xe4+dYfU3cT
 eLBETqqs3UJ2644NO8L8C/WZLhf8clnsH+foOb9i1dh17EEWvz667Cx7yPm8CLJS9WEHXmJJD3B
 Jhio39a4k8WM72ykPJCOkmLayjf3PHXJfNBY6qyNso1ILxy5EqAzxwtFzSbWzmKPquuSdubmiNZ
 izYRb3G87NXKT/PyhxgPmtfrJlulGggBjjgHjb/e+In03mMVBmkg+cUhBPuUFioy8grFC/7hrG2
 YLJ6FYWOWN9pQAdhk7iu70wIKw3BnH6awEITKkJN8kVyx02xqHyJlLSVGvzTNkMQGyS4tvjEK3u
 U0XIsJ5TeAklJCBLYEflTdnTmEtACyE6sch1nr/U/R6TwBwOXFVb6a0Tq3ABTrvS0WN+t8unY75
 yqJRtD4uVSq8fQooZn1kN3o1RSb5k1+sSkIpmh7b4tTnLB9mUNnrWWdCQzLzYujfQZY3ep+SCo7
 8gD+S5YOK9/Uhc97ICQ==
X-Proofpoint-GUID: P_yIHIpaYbTVgloiKvNK4WGZUCJ1lR1i
X-Proofpoint-ORIG-GUID: P_yIHIpaYbTVgloiKvNK4WGZUCJ1lR1i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX3f+KmWtJN4CA
 7ySdEzVxGbA0DxnNbVoaMYPOmbX36c/dohHOBa3VcdPT1SlLsa+gwwbFwfvK5b85ZjVGDj2QO6g
 e6D+lod8bjJ5tEbRJf+eO4SBsTraH6s=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
