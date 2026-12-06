Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555682;
	b=IDJgJzO8LVkH6Ulw4nwqG7CZXN2i+rUvvSGN28XXAmelI/TPvAeFbJCgVJ0vQGLyZnBR
	 heZXDTR2+Zm7cBUaeKLi/A5glUimku5V6EVRPk9b2HXanMW4rbQ7WsoQfGBfiEYY/NdPx
	 Vvf08cz5zCxvYlXQ48DW0mS97AjNanLbXt52soqbs8jK0J+v3N/UT4iCfbJzXAGcPte6C
	 Ojjyg/Fh2CKHvS3PL+k5xlZlAutIPkAdRzf4xxO+2LxR6Dk9JcBJ5TZzuvAIVGN9tCQbv
	 4JEvp1zSsPMSgGAUccbpOWOT1iFR5Yl0VWzp87TGL0lnE+dsQF2K6qzn4MZYMSemV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
	b=ZUqXupYPTP0RpD7njDMf+Iuj2yuu3LKTk45IOt3coZH5u8vcIkK073W0BhmtYlH05lrT
	 Nd6nlgVWpgKR7VNqJgbKgbIKQeplFidbQB6jhwQbo4DrQwvucpm0xdj5OcLEqPrRJpXmu
	 pQXW1leGcTSJQWHRhy4f0J4anPHguupInThXoXU6Y7dXDTh/HLJAOm0FwboKau3GBeQ5c
	 mFsqlrZz41jYzCdWYiy/sUIGGNARQMJy6v220AyKklawOkBTdnSSFN/viH4UNVCjWYvZE
	 l1q3tUcOHXwVVcwMFKEZ++wG1TvOr60SqAIjJ6d7hr66X5OfVd7zynm3kJ3/cReVLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570D8606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL09c346516
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 11:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XcK61PRmVs7cp0k2nqDaL8A8
	gKDnFL8/wyKAOutJYEY=; b=Ia94itdBYJYn4N4imcpufM7fzR41YFfZULRBRcNT
	tFjzXYfiAxcnf2jDyzxLPWVzCVDMLik62aet9Iknma6VI2LvNJeDL/k0PWiEUaF8
	vOpozJqvQHDkl6m9WOqOAjc9M3Bs4iz56BaA1yq4h+AQF8zWSJkM1v0SHjVfdp0/
	zYksbJLab1xc6kTMYodN19WpT8AZmtmz83PthnDuP/LMtpJIvrFejv6AZiodmazD
	ZXVDd1bDliiNdFjog/rWQas6QhE0V+v/4vGVhfml+IRO113quXcDw4NbOKhwRO+E
	jmheHRr7xTuQKoTXrX7MBH2sRmz99IYgM14PD+nfasxV5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3dcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:14:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so268819585a.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555680; x=1797160480; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=avYjlFAMesORzLv20HOWoLU/U93eCWQB+LtO/HWKWmyJYK/LPcJPxeghkwa/USXJga
         5knPqe84hrRsCB6o6AxKK4NvlXweiI/1i9F3yo9CQemom4UyvhWXncXZ5SPGpd7H3OxG
         SCmMyMqh18taAXU+Py367OCilcm0nDOxdSBTk4nzxs4gkCw2j75p3smv5A4qIt7NSmq1
         fpEk+Cn3sKHF1CR9C6t+gNwZsBEkKbJE+ex2HbHik2vFpP0zoYlrgahcVPkKa78o40QM
         VrJlUkCcVm7iGjWHmxzjBCuBo6fYxzYgiilOHTTDNoLTQK8KledcHdkschrIXRTmBTQh
         QRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555680; x=1797160480;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=Qfp/zWTIK89KdpnqS6ckqBpU8dxBTLFpAkSmkXdYHoGWPLJ3AWFN66XAAB7boyLfVk
         Ql1ZVoAf5tG5Vwlu3ZANyFzFq9QhOEIiNmJ2X2t5acia6YidnXBzj//GpkHVlxhn8iZy
         DbVoFXF7opQyR6+BDSdFcW7u1CZiQpdLapl9kTU+WFrCpLzxT8o+Gp3e/BYSWgfdZI30
         iDQ8MKNwbVJJ8m4Qo6nS3JV1YyDdT1Ew9Jeh++Unid8UtCc18mk69hfs4B41ujfalfP3
         xocAcpIPrEnedreekoJp47jqWFRmJV8ZTeoRabK13VDL4MbyJ9J6AcGd3qPUAnqE6N5p
         13Jg==
X-Forwarded-Encrypted: i=1; AL+hErEpr79a0BoCrD9lUy+ZA+I4V8EROAOQGfZJQTKEBXelhx26A1YgT8tP3PjC7tdYLJhlzpsZtA5wxCBE@vger.kernel.org
X-Gm-Message-State: APuU4Z8zN3k22hgG9AD2q2Ii9wuqDhAn5pY4RkngrmGlaWc/Uqk9fapK
	WdBMQTQNRYl/2D/jHkAUO8h/bH0d5s8Jxaj7jWhFdLb6NzTct1vBMIcDs48kJwXrZkAvjiXizDg
	spDalg/3fh6VfLTp3dYjMZ0luS9D3j1zIqJihu1Xq8Uc3n2t2ed+qDJMzVbP8qJei
X-Gm-Gg: AZFdTZculahWfq0Lri26hPVGehJiFl4wajKmerr9W8zlwv/j3No3QUzTCHWrR87jo7a
	MAl56H45R6jvdT2GsU/+ZofYxtcSS1DqTZKP5Kmlb+pU0D3VBhdE3zGX4HsYVBaRsB7a2hiYbOM
	EaVelSzdvU7i0W2lvqGwjpKjeD4OugUcFEM9/EtgRgD0P/GvG5NR/tgqLxG7VwHros0HUu1WmYc
	ycgi+V4d0LNLV9dEW6y2tautqtxcXOLJ/WstlIH5s+bK566IDbiOY+JPjMheKfGFLOMoLImwV4l
	3/k7OSxVwwAka0msiuiVttBfqj7BxEAq5LrUgZ9Dls9VUoyxDMug2d21w3HgeNH1sRRuV+mTNty
	jaYheZkxrSVShbfUgcwdDTyaXkiTOJGpoGf6r/wm03KmcAPSyTf2K4mkAmr2GK+nm9u+FKDmH7D
	8qX/QVkRkBuXeDHHC8CEGdICYZaf53rwc0VSMRRKEPqeKUMW+jZelResX7OcZj
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103675785a.58.1796555680518;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103672585a.58.1796555680016;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa637dsm2168831e87.75.2026.12.06.03.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:14:37 -0800 (PST)
Date: Sun, 6 Dec 2026 13:14:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: krzk@kernel.org, robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/6] dt-bindings: display/msm: Add SM7250 MDSS
Message-ID: <2nkajkwoccmbisjgpxzivsa3wmnhvuzec2ugjjcopx6cu3ngnh@l4ueysk74azj>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-4-30bdec59d204@brar.si>
 <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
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
In-Reply-To: <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX1eC/ZDikViV+
 tuGGmkTobEZ4M8UNSz08d8+cDlz1LtXqY8J/ld4vrGMrA9I70/Xc/EwwBYOxlHshI3hut83jWXU
 5CH29ahMpzO3lk146NLs8WzsaFLCB74=
X-Proofpoint-ORIG-GUID: bPhiDStiKqFiVsDLo9b_WreOiS02z2OS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX+I8iAGOGhR/W
 QpwbKC7MsdArRkVmjqhknlq3JVolPzrnXaQOl+lvF8et1TFsv8o0KfjJ0ZlPSg3v/l2wzUi8ZT9
 JH4XtksIrEJPVig7UEF2xX+8bq4ApsiWKbsxN559aYXvreM4F+8K53oQZgLBZFnxyGzi3zHO4hI
 3COUfCT6AKuzxWNhewyuyC83axAfKU6OhiCaAaFzydyIAQ636Vk7c/KSK3wwHh5YLYp4w+M0WoS
 nY/6LAJmu6sXp+EjBC2lZyleEn0JqOiV9ySG6eeSN7uPh9WxpxDiDLsrdH0uU3D6IWYgv8tjtzT
 SowxBInlFnlaHD6GW56/KUUb1g/RI674kxC/9gcwLvx77BDKZ2mZ/9yGDSV99k/2qgoLBIpi35V
 RpnnnEEtZd7I2bVTBo7Qxa+r4pDn3eeltXct6nDszNt8bgubT3zuSBRNstSHXG9SFBxpbgIJnyx
 woXL1GaL0lveDB/kkTA==
X-Proofpoint-GUID: bPhiDStiKqFiVsDLo9b_WreOiS02z2OS
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1543a1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VWk5luo3V2JT8K_T6cIA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sat, Nov 14, 2026 at 11:17:11AM +0000, Ishu Brar wrote:
> Hi Krzysztof,
> 
> I forgot to carry your Reviewed-by from v2 [1]. Both dsi0_out and
> dsi1_out endpoints are fixed in v3 as you asked, and the tag is in my
> tree for the next revision. Sorry for the noise.
> 
> [1] https://lore.kernel.org/all/20261112-gifted-feathered-ermine-443bae@quoll/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> #from v2

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
