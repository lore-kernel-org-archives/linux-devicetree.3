Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602603;
	b=ShSiK2DJjBaveB7lH2msVVXyPjU1TMAJXkLgFTkrBQfpxV0LAvWg1xoMTaXE1cbjFNjh
	 jcPtU4v9m7vFjIo9RfpzYwosfKV+9v6Dmo9lLky1ZIxddoLuSeiNlFNUqCekCrSOcDmGp
	 QsRmhW++TFVzooOgCpDxrMXQwQ0LyiYwscIXk9BbqPRA8SuMFviuByH2WiXpTChe+XO9o
	 Wm/HgBULgCTMOD+BPrypu02+uAmbjwJ9eau3gu9ooA5qfAKGKWkkt58NaBFVat1RU6UkY
	 vkf4Is3+lBwA0K53dh39Fs+1G6e5CCU7SPtE0UvLgXutRCWIYwLV3ehWMcz9jdxSjsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
	b=O5wm/Hon6aE8/bAGvnYgPAGaXGcTt1ylzKVVA+ogWojQScNj02Da4gxNWY+UyMvnkWB9
	 2i+l27hwQfVE88a5cz1UWMU9+ocxIMXAh8NOAON+3MgXVG3TuLTzear2mVh3qBBLJ9Qiz
	 +2cj4birQslywILTKQ8qLDURHKTd8YeF0CxTNf5X7M+jIMSVMTnar9Q4+ZCWWKfxXXr3m
	 Mcu7XCG9Ypv3bUlBR8mVC0mGbdOXvSi8UQhO1DJonEMbq/1k/y5sTZO5Ca5JjdbPbTpsX
	 z+tEIdiB6Q3yqHVM8lhzvZwaBNE9pDkF8BMt/A8uuQxTkWvUDXC4sBIRrFSX6F4jZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zq24oPxk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1897C606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1897C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zq24oPxk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr6M2075048
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:03:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EYFBaMEA04RLL9sTgaKhulsr
	QVd4DpbxaogQd6dR1cY=; b=A18BCt1Sob4w8kGfM7rbsy4/yPuKZlPMg0EFOZK+
	ewI6Zs7PDd/r/gVUxxlQeOm0MVbYioOW+V1vNaE1fcBHZ/xsheIc/CLH6OoPElIj
	5vR6qcRo3FGMNIRekGTCaE9YtHX97q6rsTgY9k6yjCdb+TY0xZJK4yctEKU0zNRJ
	GHnEMKnsBsJUWQYYJxkCWLE2jgNVow9m8FgbfhF5r3aiYIHKS7Yf3pVwbjf3fo92
	zniGj542K7B+enl3HWR6EDsi9jMGYywjoH3KA43QGPABzE/SBcEORmC4H44IvYi1
	TzpVN3/K7vXUFzA3VfhkLKfSv5ARtzCR5/Ze5ytrEu9UuA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5anqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:03:21 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd85c85ee8so210367137.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602600; x=1798207400; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=Zq24oPxk3lXg6OPC5kUPph0drN2zffd14uir9fh8zU1AF658GdnhXxJ2mRMDBr12ue
         qHMAJVqpttqEZtyKLh8Vr0OxZ8hcqIhTomaayJGa+3FqLnCMgOM1byzAIF7ombgC/OZM
         LMKRitE8l57CRFfhEI4N3uMpggVbIxUk5Y1igSJ0Sop4Qsq8+Ig5XzmvYM7iG+jTtpVE
         gn9q6hbBfcuv3V6uZLuO7P5X+Mpawvkl+r29Kkl2igvSode3CYjVRgYDm4tA/o41nvxy
         l6ZEsX7AzLRXei27GdrnJGBj1k5h7bCfO2FkoipwuM7UhiBrIokRV8DSTlGetm3fY1wu
         bX+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602600; x=1798207400;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=lUhBDjDFSHCpu4lzhAdoK7szDfg2jEn0fCbHBYE910NkA6wJ5p7NwJV2yUfddJlMVP
         EQY+lkbm5xA928sjQymlzJpXGmSnfSR4oC4RGU4uarkQoQX1whz3FiRyyRQ5qJQzd3a0
         UA+ybyqusxkxp9YvrPRBI3PfxVsprW9I8PdLdGJGJfRQxRIr/ptEJQS8gPjjaH7xZ2ro
         161vGTB8bt/zuBQ4ATWWLdAQ6+P0lzeYFKnQm9JbPFt+IO2E0aJ4+ssPHdrkCYsstT9O
         1xj5ZWTMssduB9S/OP9wY5Zas+WQx8uQPh4lmZBTQOxzwRDlvSYq2okTudgYspzzAX0Q
         aKIw==
X-Forwarded-Encrypted: i=1; AL+hErEUwASzYcCpX8lpakcZ1/PRVvnivnJp3FPk4RAF7cXFt4fqMKlFfOJV4PM77Zhe5Co+K8qu2g1IrErd@vger.kernel.org
X-Gm-Message-State: AB4q+uGEit2VSub2JKEE3OYmyHgFRxSh9TnKdhA4J8F+Xr0TyyHxCpob
	4H3YfgYz5hEYnXxFfEZNf0ralmqYJ7z315iS4bm+N/2SC+FkiLZRgSehtWnXs56ONzCRvr6qXMy
	3+zGq7dKzVecJ2Wv/tJzt/F29hlnCw20vcYwFZ4sDRr2lCSKW9pqVif+jdYKMMUU9
X-Gm-Gg: AZFdTZd35ijGSeZNOmpMdvAKlkAJlVetxX85hi0clJWbyaNIUI5em5yccSP/LR81rDU
	7KmrQ//ceyXLF2z6XMRcXMMnVTnAc/sjrffqTwpy2kfkQBJ/UIpwQU1NKIIq1eBGg6n6iwkMuhG
	3+ZigigmYy/+SAofQyl1PTxRtC/EkqTwBxJp/s/V8JkmMmHcGvgfyTM7i85tfTA66m/hQWhZgAZ
	FfOD8z0vC8s9mQBapq/6X9nL9eyXC1ehMaUvLad8j8ttP0MFblLif4a1CRe+r//P7aYy8sewuqH
	QvaFbu84m9bfHWwCZ5+aD3DQcvO73UF0KyZ9HFXxgBixqMTJ1o3N/eP97EjuS/EmnKtfH5R2mxO
	4LQaqrNxPQbrJMbvViNJgTg/M+XV+BsbBJgG1ZM3I1cN1/IER4rIM8fYVR+2+seBw/ui2vjsn5F
	BS6eC4KjAee7217z7R79I6yzGmbYujBTCwOLNyTVVcc1I8RwOuv2w9Xk2RhivB7VphlM90wv7c
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2681060137.1.1797602600052;
        Fri, 18 Dec 2026 06:03:20 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2680988137.1.1797602599115;
        Fri, 18 Dec 2026 06:03:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f204fsm2424369e87.14.2026.12.18.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:03:18 -0800 (PST)
Date: Fri, 18 Dec 2026 16:03:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
        neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Message-ID: <hicyum2l4nmdqgi4jhur7kwwp3fvoyjdj46s2sinqbohrhjigb@nixi7i66evby>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
 <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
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
In-Reply-To: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX4Q8/dbzEUeTd
 IVpABXsyQ0xMj1Q7fWNZBwmhVkzGZclVNPT3K/Lt4xE7BheYAu04YwJQiPrVl0k2Yb5fFxPmQ4i
 MZc8+TUMg0m1mpfTGW3pJd9XvyWP61yvOuyN2+bxogwsmEyFy8Q0pT4LElanmQzQD9p6RGBPifC
 UfHxEnd2WI288wc1g/UVqsNBnjTBh6q5loA6Juyur4dObCT6WzOtPoUOmUS8A2IbLay5W2FXpCw
 q+83t3iFvNOV4CSAeNATNhwFfSwaii5jTTkeGARyrEdHizeeV4yMsZJ/J/YlUuyZi66wEPXnBXk
 5s1E3Gw4kFo2OkGuKS8w7Q+b3kf//Ha2/acogL3jJX8/H6KS8pgm9wa6BMYZXefDuK30QYezMsW
 JGkjBJ46yRvsLOdQ8WO4RmHAEz5fTmhxq4gQUoV/xweL+5e683me1R4iZBpFCwQQFSYmcWZq8Ha
 zjx2J/AQR7G6YTv63yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX/OBY1uSBZ2q0
 Xfu++sSfdO3Mct/APdEYfuIwdu4+Bgr7yH3GQ92eEnWloR3ELDi7EGVHp6f0OftDf93DsWRzOJ2
 ov0jd6wwkicT5VGiVzjhU6f7J4Eiw8M=
X-Proofpoint-ORIG-GUID: KqCE2JTdkhvhi83ieI_Pfu0VdWIGtLB4
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253d29 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L08H_ryFlcvnD9dysYQA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: KqCE2JTdkhvhi83ieI_Pfu0VdWIGtLB4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

On Fri, Dec 18, 2026 at 06:55:26PM +0530, Nabige Aala wrote:
> 
> On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
> >    in commit log
> > --
> > 
> > commit bce373502b4fdc78ed508e2029c78b12507c0e67
> > Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
> > 
> > dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
> > 
> > This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> > devicetree binding.
> > 
> > > Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> > > differences against SM8750 (v12.0):
> > >   - Added additional DSPP blocks
> > >   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
> > >   - Added one more DP
> > [Severity: Low]
> > Is the SM8750 interface comparison accurate?
> > 
> > sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> > only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> > remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> > INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
> As per the Pakala DPU block diagram, INTF_5 is present.

Which means you have a catalog file to fix.

> > 

-- 
With best wishes
Dmitry
