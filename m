Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117483;
	b=oCPEqBAYirEIfARDZiNdmlELSkJkETKSse3gvfkNkqql7BIvX/MzfKKDSXNTDSN5ZI3y
	 Czvfya3lW4xWH+su3qdGaXGaLHEi09x0FlyuJfUxj1mPQxPWzO2JGhci+G60uwblhTTYg
	 MqEMRWqTo8P59t6Q6D8rgtHUl/ae9VpgtQHO6B3n+PMAPPwFFOKM8UN2RAgKSdz17EJL3
	 qNJNFsi22+xtQexfHSl/dKGEd2YoUUqqNArqarnwKNdUl9MJKXXWUg3elIdgYgEVVeM6X
	 DIMpfuBZdx7YvxsJPEguWh33uhXOZUQ9QiT0CLvO8GkN2MMxMuGrigsCwsAF6sm1aOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
	b=PAkNgUtaENHLus6Rj573RjrKqq/r7w1ToXF4yUaYuBqdeqSjGV3C0dMgAiJQTIzudSzV
	 VOv2a567PpPh6qrE0lw/iO4a9nI5ecLIBSAC8e8fqnsU/0cf51BRUUhShjxzsqViM3Pp5
	 V56Heqmmi6FlyZvTELVI2x+IWPuwzL8HeEjeMgCF1kR9kI++lYTzxDhdKmn4E0N7v2sZG
	 LJmWeqrTSqPdf/JpcqwDnMCKleBSVHaZU4BKBZ3Gal6H4Pv89ru1pf3PVAlQBwBhYlg/I
	 jRIRJhyk9AJ4301JGn+EY0svvzS4Dt6e9G+3Q38LJbp8Sgk0+9su6sSBn76bRHqXqng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9F1606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIak8Z2190224
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=; b=oGBfljWojLC2ScO5
	JSF5mFUJtDV1S2DuYwnXkLZ8q+oftCHCGt71Mi4m8DB5eI0VKvFDzkWbuuUuytpp
	fNimjyti2Dxyl9X8ag0UYdsEO918bGrzooKOrngJ2/ICTO4JZTwIatkGxp9J6X0z
	ytHEmPEK2g9tyAmN32821cjKoRvDMIpc4HEpvXadDKp2RLtKDFVmnxcZr99kMkco
	isYMvfy1gj8hTL6O/16s+cvO5GZ3L9gy/sU7R/w3TdJw64wzjGC/PjJVUo616jur
	qx+Ks0XM0KkZsJ2YEgxYM+EWsPIWNjqBiAsV1S24uU6i0C5m7tkHLyCX2Z0KbWFw
	gMVTZA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1mb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so44683391cf.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117481; x=1797722281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=Tg8sD9aOWlKOfoeuAymeHReZO2mXPcZMQXhY9LE6zJn2L3MPuLorplGa6VAGimplTc
         mbBqm+kK+jQ9vfd1yTa2P6BppbQX7lpJ2RnfJCGRxnwcyo3x+2uTXIZdXmUU6P+eD5GX
         uFy9iwXn40YqvPoI+QiJ41DH7OcJMrhCktRft1qYuhNSaUk3mQWOXi1IydALsllFIZKt
         57msG8mCPu4OU4c2kXQkoc+vfstBg9i7/7pIEU2IAZbDxrYBNndt4kJtrnBsE46V/6aq
         lFgXThdr9OnTCYD9f/lqMK0khOH1BPNVAuLOyGEf/kOrmWy9bWe4wPqfUBB5hIGTB4W8
         6xyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117481; x=1797722281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=eKmNEyYH5QahhIzVuE+oTD7CmHii5VCikm7HUWrM5txWRuPsgEiAqD6gxFwNUxnM/y
         fXR0d1Mv9dShmrkLtlWKoKyPr49Nzh1tRAX45j+WSy//74IlHe7BUnhYzV+O21FDiXF5
         f6nyW6C8Go4SEsvoGY/cADxTdUd++lIwK6gyooLrfpjS+dH7+Dfvi63d+CwLED3PZJ0a
         VG+Rd2U6ljddCRvVR7kaELIW/E1uOfTQ1RcbjyiQxeXqTJv7H4q9IYHin7QTtp2ul0cY
         VL2HGLQ633uPfl2J6fIdd1Om9mDozHdP4UBsYwPZeCCa3Gz/f1bZIkvblFg+fwlnFxjW
         l4mQ==
X-Forwarded-Encrypted: i=1; AL+hErFHBlbwv3bWZXn523RXjzBG7XkHX+oLJwmuZKpiH90W/DCNKcEleF1Zj1gTP1WEneMdtEMEU51ZcLiM@vger.kernel.org
X-Gm-Message-State: APuU4Z+FL0PHmZGxUpKO4tPlvCSFo9JNd1pfQjcOA7dIAgU3RWjWjA/+
	RV64024rajTnF/+EJi5/GaX3Kk0nTg8Ec6I0rLsGnjin0FI5ldPgWwdqyoXALVDGcWzuC58B4Qa
	qp0K5soaySDs08uuZnTlBIz7xAmSfhSxYi0pbgBFAFT+DrVXMppU2kHgenMHfdg+U
X-Gm-Gg: AZFdTZe7ERbttGBOWmAvFm+iAcZmL4jWkQbn4y6WZRm1feSg/r2v3FqXua1A2QSFvts
	33gqkxaoZvIJjRtCb6to15qqRgErpUGGOr39XluS5qSTo8dWAXT9FIqMsAtZfCgtw6nFrSM9k41
	ldzdA6a8UNgDxb0uyKhxFqeNpP8fXR0ZE9RKZDOXtUAk8F1paFMmWcbmQUMVX8Fm+ShwsNDqXkb
	7Lyb8OlD3mCHhoB9lTCHaA0go876ErP/m2sIOtfeyjYwInO+p29o5XDdePbxmHxTniOdKlo28fB
	tSCVRtSUQ3pwtGFR7rP4xFM7mkGQetgY90V8+VhV8UC8luDoA/rpYlsPfXzWMUotdbZXMsByfI2
	19tMxhlqhGQN/8t5lBsnZq2rkibq1p3xDPH8Y2w/noJSoJ1YiA9fLwnY5CAIBeIvs8G6kxF8lvG
	o24MAhBy3cib4Wm8U43sTQxYi3JolA7+zzty/2IZuXhhnNsvSA6koUkHv4wASs5Q==
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39639281cf.62.1797117481471;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39638811cf.62.1797117481046;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
Date: Sun, 13 Dec 2026 01:17:34 +0200
Message-ID: <179711279329.3092400.9643971607529594842.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwHLn/6vRjoa+
 ifNLDysOXGL0cMfIz8ed1bSKBi5rp9EbKvJk6/DskL8wzGQ85hNjK1SCLPwrC6cpWFjkbgDZc3J
 3TYm2nLUgaHq756a8+LZriDFW5kqTDTmlHPIGMKzdhAilbxiXoA9qW3gjOQ8x3cMb53YcbGq5mp
 wbtl+7nZHqXw/iAnxFCv6wSeyXhmvmpwfq8FP9MsCfwo6Vsz3d6mLaJshROUaYQX/ExaMAYgr/s
 dd/h9/W4CXl9sK6xwYivVgrT80DMKAootG9KVyXWQmFm3bSWzzSeuLW7PhuSibujV7jMyydY0P1
 2CZV+GxKyIpjKBs0kg+nhx6G8i2YBKcfcdj4QkAeDbmmNFSUAnIrEWVuWR4a6V9PmtqMHWFkGtj
 IsAu2/gSe3tWGr02TcWh4Vp0De5E88HFgZcd5zbB3uWzpigIyW1dNiO5K7efSY/rN3tH+AF4I2T
 IEWyXh9B9LOK0Uj+vag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXw1txYl6GYfU4
 bMEfiGKTuTY7ufbdK4ACWyAcmgSaUp/zVEoktP9blbTYJ2KZ1El8BUORr3T5rq0qSB9EsYGotUU
 yjIOnL9DF9m4Lw9N78RCtUBKm2xEfpA=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd62a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=bW1_1zE_pmlXNi5yVFYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: iZSu-24Mo5O1GFXN_srA7no7WeNX5lBp
X-Proofpoint-GUID: iZSu-24Mo5O1GFXN_srA7no7WeNX5lBp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Tue, 10 Nov 2026 14:02:56 +0100, Krzysztof Kozlowski wrote:
> Emails to Mahadevan bounce permanently (error 550), so change the
> maintainer to DRM MSM maintainers (Dmitry Baryshkov and Rob Clark).

Applied to msm-next, thanks!

[1/1] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2cec38f5382a

Best regards,
-- 
With best wishes
Dmitry


