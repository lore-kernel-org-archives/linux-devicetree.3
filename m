Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003288;
	b=ckrDCNuzoHih4rIqZ1Coz6gml1ov6l80SRVwTvh5aBGSsafN4bFKQ49nL43rF2NNgsUk
	 WVc93yZ13uFIGvIw1L2FIbQlz22HC8foH2DdR6s4EaddCEyQCYkB9N9RU3MR0ELdLhsV5
	 YTEfwKUKtCGMQ/piJ9MAvgmygPF9SmRd3W+EEOzcvHh+pl0RvxTMpeQW0WWuIRgXB3nWP
	 QXrivjrfTiEYHwtX9eU+rZRYlce/UORnRZuZnaNKmmZvHvvl2oG7uB/sEU78X8q+NId7M
	 G/uqdmGU2eOD2CYE0DBAm35ICgqJdRreKpBmIUBax4ixavNRlYP6DEgtOGRTPiXutDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
	b=DRIxsQmWyfp2m0VhpIUsF7EyV0E20awEuR/3SqSQmOfZR2wDymYTgYLgdOXZTKnuFlL3
	 iFrblvnxc+gWk5XGyTiLw8HrGGwiRyRggRjDck/NbOH/EybG9JhsOgoK71KQuQOyHq/IB
	 DU8qDay4W/cVSLdc3CdusN4bMoKWmUcNZvRZrptjI9OhVK6VpEzsmGyKMWIEAzyaVGz+W
	 TfgWY3l++WgO1KUcZBu9cLyc8qpB+1CVHNYZQ7nFYwUabAZ/3f2O/gJqf6o98bPelNn5I
	 hmeBnLopDEPangJshSGUiPS0FA8TTz2odEb/9Vrb6QXj3uqE0HQbirlXmIHdHl7PXEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED582606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED582606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwHbK1724455
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p2NSKQliXQd
	sGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=; b=VPIusHvKKf4unbyzoMs6DjBK5vS
	7wbzK4PnBtktM/Z1QOPWgLYf5KTlsQetI5XEXS+Zc42dILMtMKCNJ70TJPRvRQ5Q
	FgO7IwRpxcI5gR47Sc1drTUbt6YQ3MMArMKRfmXinVjmmkWXf8GO+FsNmWvOASmu
	Dsp+ONp1VArWPJ77w6tikbZtLX8LsbW8nQPrdAp4moTh+eMKjWC8s421jSOnRbjn
	2QB2ql1wEjrIEynnyZb5IlzondjD5LX/gOrnP4nmHGKp/RAFh10Yr1SlSSiU2Sl/
	MNhpJVlUjGW7FU011X4LhS4c45QoQnr0fnYp7m/VY83k47LOPTRqqBS2SGg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb0v5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:34:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so899006a12.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003286; x=1797608086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=RTLwoi6eSJFXXh5hLB+spHN6rEvrWKQdKvKO6JSyFo2OxbqjhMh/5UZP4TqNW1rFlU
         rLJ5YC1ah6JHBKV/KFdP3aQoy3Z8+50giGOZIALQCXugMkHtyrv5dYqOtD5UK2fAQVZb
         EmgnKrr5JHeCfSjPRFUJyn9mCaYeXihaUDLe1//M3FKy3DIePoEIGhBIqS8lG4CqCq5I
         0rkyOpRdsiIWs5pFDhTY2KcoSHUfbb+Xs8TMGR7JgxzA0LRGV0rohERe8tnzHET7z+pV
         Utcpn5oeUgNRLjyS0Vr8vN9h3RRawZI8D87gSmrCZeNQ605yNgn0vKifjCUs5Xyb7gt5
         H2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003286; x=1797608086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=SJvrvKDegkaHzt9XDfgtQTB0R2tJ7bjYG7682k/Bh7wXn76cdGsedJ3bLa/e4EQFr7
         dBUwuFrpKDqw+blrfR+9aE5Py+7rQ9LQXuhMrPV6Z+Rwqzni6GMNJJJsM0TI2pfGrA+6
         yGJKpjGGC5C3eRYAh0qZzba4lSSz8N74fN7d5Y4knMZJK/nHaz/iI+b2LtczxJJmJD31
         KLZ6RCoSbcg2ipFoxKiaCW+u4HQCg+EFqNIsQjujJR6lx7LDadScRiDIqBnesguD9uey
         9p4PHJwXdzVipyICgyCv5bc5pi6hclqfjnH0AqDlQ3rXbfRwoHPXl74mCSxa1Ao+TID/
         2jrg==
X-Forwarded-Encrypted: i=1; AL+hErFx/7SMrSPdiO6dyPx/dNe2ZQxeqy2GQRTQHSMcgTCkdME4iiV5Q6Z5m9nE7Gb5in5mCygK8P9our27@vger.kernel.org
X-Gm-Message-State: APuU4Z9aMkaTUbw6HbLklipD0SiNuz5q4obsK48jJdJcYhg+ay9mIPFp
	yw4lYjK8mrhgIreGuU4Ar0CMa0YspUh4GXkuZTZp9f5AquJlxsrYriWtAJ2OzN776OEseqQlWmg
	1ovpeiPsIZdz98nRSLO6nD9p2hOrJXmu/7i8DOESpSKnTpq9CxFAdfBIsyjC4IyBi
X-Gm-Gg: AZFdTZcWMLK82uCgEJf8HMW+bTrvFFQEPDDZLHcJ98mh/jDdTqRM/qyP+DbNZETYKAd
	9sbKSuE+IZTPGEA5sSuB/tTJ4cZUwvXZlruxFdsLBf/LSadEzzAHgCQqmX1+xgRozp8ubnkEIY5
	Iew2VheJLdbFEoAQbt3m68cH71gPgvZbuqOtFAVIpmJECt+MuL2+GunwOolNQgdE8ZPisxI5G1G
	agnJ5EUxfZ2U7DBYEVbWwRMPdQY8EK732ST7zAfq7CnWoyrgussMs66uZzKl9K2WlaTLmnVfuGx
	mh+01QWmBf4aAUKE7uZzVCcaBuP/D6X776XxYEa2VWdpylgOz3fbhRPyE13aGjjDvIPxFq6GVOX
	YYHotuvhQwfw2H6LmnrTlZW3oBfQFf4x4vG7pkofk0dxDrZ8rUy6BHsM41FvPQayOF6RpKCvTy3
	JS/pSlvaEDfk2tu0XKfTF+C9Gk/Q+10lwHs8BqFaYZ5kGwZzXb2I3eZ+k=
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389840637.62.1797003285652;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389817637.62.1797003285208;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1804975a12.13.2026.12.11.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Fri, 11 Dec 2026 21:04:39 +0530
Message-ID: <20261211153439.1306248-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX9Cjn5mZApsFb
 D9KjGx0XxkIFzwHsc0ugdMyQBjrwpqb24LJ+BlRi9KYf7k3LrM69EKkkCf2pQUIXptyugrEvieC
 P/RKNgoo6w2jXzSS/RNEssgTvq6urJk=
X-Proofpoint-GUID: a__vXcZke5VozZ9qTjilgFdeXDwOxV2S
X-Proofpoint-ORIG-GUID: a__vXcZke5VozZ9qTjilgFdeXDwOxV2S
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c1816 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yc9kpVLTWR7VttKJJ4EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5g12mcf+bXiD
 KShvcHpD40SDhauri6HQbrc26yeDEvaKXeP3m4rouX2YfeSkT/O0vHElULm9ukeJL1EhOcmNfSC
 to6YRiuHuOSuY+N06YFWcc1ZDgw5uzpUbWLCgIz0V69sj4DIVA4dYRGwbp4JM+q3SDRCT/wrZOE
 hHSWHyGVBVRbxhUumi8xd07Thyy/6yBISykVNrsiXIpC07zjK3yRzf/uuo0HBJFrlJ5G+8tuuGu
 /efDUct/hFHwybU0XTBHZ09hJMDwkgIY63aciIDw1xqqRMwiMT0BO9P5CexxdrpbVR1MKpHlBV4
 EvWsn6f/j21IURs25JhWm79drmK77Si7T6jkzy9rHlTJS3r9udn/Yz1sl0bIS9PjYQ4Vl+Cr55Z
 f9wgberNvZnAHRdYV1GB2oohnKM5OZ7uhpSppe6fwyYzim1Hoxo4IRoipA0s2HkcLEQkXfwrV6g
 bG84REdmNqHfGPXD6gQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, which has been applied:
https://lore.kernel.org/r/cover.1796221003.git.yadu.mg@oss.qualcomm.com

Yadu
