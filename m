Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800159;
	b=SdohHzyumBqd3+T/Cu5OYvW+Qz5kFUPoms8cDiaGcxrm1CWDm0AvEmwPWfXhl7FUxUIW
	 5C2mFD0xgEG6OdEQykdu1XKt6NcmPcJenA3kj66Hz/DK8EiwV0V8kNV+saAgD+gsbB9Te
	 4aeuYTjBTdqPb/NSx+6JvCM9v84GbkS5pLaocBYYRdfEgUMCB9TPjfFAZ4krM4zpPFBMk
	 54hXtBZGeQz8Dkw5bm6zFyqYVdmcjkxKtihb28fA+g1GKsN+enWXvDIL3TvmgL6oci6CT
	 CoxuXeL/a9s+1R6DVWj4qRyXPdqa0YMB0r0DG0tN7zcOIcekKjGt8btW0kcFDk8GZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
	b=NZ/GfpkYgTr3wWN7B3RVcD11PZPaMm3+PAzHxQhVYwKy90ryn6uQAiimKUu8yrAbhCbN
	 jdqxl5+4UmPsRVoswyZi/p1DCigQsD8gB7xWGCGFZvKOxAD/HWEZbRiSyKbnLFvQgjBBd
	 7taFcEWDgGJbBxoILEQG2a6yvv3EdJ76mF3MreN4xu5iHdmsaloJJQZwRp6fQ1GCscFa8
	 gOvcJHcLs0/t09g3bQqRgmikOtqZP2FJt6McWb/Zw0eyLsBsSUmQ7fIG8u2wD/Fvo42jX
	 VY1oVlemg3YTCznuKaFTOxDWasvgrMp6yrKn6g8U6r7D3GQ+iSamXYAxhmegC8FCRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C27606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B943pZs3325427
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yVAuQbQ2Nph/sVp+sAHgB2mA
	HZyRdo1dhullAW1xdtI=; b=CQbtBdIufCwYE9cBAD4nieUUFthAARPIHNto/1Ps
	LSRBKGIHRP24uu09StX/V5NSoE017bNVDHmjFTq6gEpKeKbhnQGj2N4hKcT0kPQJ
	IQa+4nLtR/IW0Nx2Q/LEv6FfTyXt91fC34bt0zcJc/J5eOhNCE/FZ/zO/cOa7xLV
	f/G2LRnsMUrc/L84XSlFYpRUQ8pdwWlpzLhyWdMS4monHb6oTOho+8z0GxBlmS3y
	McJ/AtwZ9QVWQE+TIl1kkGKyoXYyoFd8+uOqYPgb+4TZTpbQEvOEu6XWMDOb3NEI
	gbzNUmaR6jIubnl/V/2EUXE53cNgwZ0Ttq5JiENT6x6j2g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh25eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:09:18 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f021f3a9ebso510175ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800157; x=1797404957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=ReM7CdgADL9pzKH3GR5WSN36280qSJfBR4s6Uozpp6VEf4smfA2vh+LWvjUhEqG4XH
         2pVSdsXcauEkrKY6OkRh6j4jW6d/FA0sLsMxGOv60M8VrOSegTAvwDGq8JBXDtSvatE7
         hIbm2qLS+6U3w/KHJ2xRK4nT51PXRCYs/wVJ/6x7poBr0MvrDRgLxZcVFgG5ep+NUwlH
         OTki3zjoXCuPAbP2x30DpSib75BgKZEFv4vd76zlt942M4pHbrYuhMI1zxGzBE6JAkHm
         NSByEttzwcvDKRFphnTICZfFEFVpINu05Fl1Rh+we4sMdZ3S4Muq0Bf5scWIY+fV2HKc
         cT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800157; x=1797404957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=2iHAE6Vr0RXv56yFxDOhI6/+ESeJhU/8FJFBDeqMrWb8f3wiRf6udVFa3o3XwQZQOl
         rmb6Ulx1svBgZknr1KCQP9jKUpl3ZQi5SfARj3l0vpr2+FzN9woaWCUGt12XnHaEZhQ6
         MfmdKB7Mj0AX2mueqGutkh7gwDyID2k0ndNceKeQIvY1c4O53ecK/QC2RaJciiSZh/i6
         Zl1XXZ0wS7DMw8NKSMVOlNZ9jRe6L6P76IXKBE12SA3FrFNjU5AmR7ymRLurntDIRNnZ
         bDRVLPJ0HWERvL36jM7FPl3d6K8xFSSNhpelPxJLA0dQD0pCvJbaTOM+u6FdDDH02Bmw
         cKeA==
X-Forwarded-Encrypted: i=1; AL+hErFFY+KETkF8+zPOiBTZgNBttqpfInb+HSCnTT2cMRGZAJrySzFPC2MAwPJarECvtoWR9fAV6yNhU4a+@vger.kernel.org
X-Gm-Message-State: APuU4Z9BdgbKuBKcEZU0yhKanbzxNn/iZeKCKx/FV30U7wJrl8mHatf6
	g79zCpGQZV7d+qDSUIhLzuLmo9I8ZfmgSFdcHlr81cZb1YpZMKqQe/V/YquAkV6m8wvVGXe3Bjr
	Qz2jGBO/mvVBmzLbp5Clz9Qw+v3c8N+8FXYJpwMlqDern97MeObGCB7y0hkjgzw9J
X-Gm-Gg: AZFdTZetZcvQuABW6hoPmz9+LJcGazqHehP2Q/JsaZ+Czisz52y0jHf9UOjZ2o8ht8n
	t3HZnCq+nuWt39RDIjS3qTUOhlqAysb3hGFBVQnFWNdO5p91jcOUA64j9tm3eCJu6RwfoWRjjkt
	+veCMC0mUvYIeLBCTiIIUVCAJtvKp0ehG4NQDr3E2dIkmJ1H3Rgvik896UzPn90miFAuoyHcXmY
	IbRvke0XyJicrCHIE+hK4vUFtw1UCsNLF4WZy9747SK8xKs6X8up/6TQuJ1ZSWTQaekdOs03rF/
	cLx1gnUIcWEFHJ533sF8VKagpD7RWJD6QHw++FzrHqgka3RcoyXtiKaRsqSFmGhH8/U87F4jwIX
	HpiUAqkfU82asBBM+zfOcqJwxon1X5EgDD+oQZQPicrcdsQO6USoGByEHKfupN4xYwxcpNzveiH
	hjsFWz0h6sAgsUIzeFRXe3zhYFuPn2BnghXXUAaHNwuy96biIrpmS0qpkIr6ub8lcBx55uZ7Zbq
	kAYVql0T/BoXYXOHRAt+V9XAx+y
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30963285ad.2.1796800157151;
        Tue, 08 Dec 2026 23:09:17 -0800 (PST)
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30962895ad.2.1796800156692;
        Tue, 08 Dec 2026 23:09:16 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de7f2sm9740925ad.47.2026.12.08.23.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:09:15 -0800 (PST)
Date: Wed, 9 Dec 2026 12:39:09 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza-evk: Enable DisplayPort
 over USB Type-C
Message-ID: <axj+lWaeRHA7An7o@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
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
In-Reply-To: <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX6yXEzKgKP1m1
 Rp6QvDk7FBG+9b5nhhBjETgMiT32bZDtTe63hejNXCHmSbPi7ajI884t3UzdZSULQk7R6PuetLh
 NrCW2+NRoezsN8SoZg8gIaYP8lSK+7f7Rgt2TX6Blyfkh/V7srSvSUHk+Sp5RpHR4FSc+EP6Dqt
 YTjh6PDEo2mHIvpdyKbYvOzX35dWcooe09m/jJry4L11Ro+MgBLzqq1uaHrBNCj1viOunM4hDbo
 vsscOYIFo6evgIKc1crHE906Iz21DbN8MN6ai+iZrMWe3bFbqlXwnfTOZBImVdFYLjDjgXaESqs
 phP/z1ESEZ2az94FvIkb3i7z3KzkRDG3oziMu9dGQCGL5RdtbjcX1DbzWPNIQNNrkU5tZhqd+6H
 C8mH2zmJONHmE2Iz+H3fm9/NSOoklQ/agEfuEkHAa7Tm0WSwhYHT2Gsbs0D5pN8RSK2TpmlNNi9
 MtLuYSKr/8oquWRvynA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX/hE8v45seDfn
 VIbx8mLs66G84lLh/HCY2bzWWQVfzecFZdWRkLP1CuGc7p486Qcj56RBehLofV0nIMsDMrP4vaJ
 jAwzqtdpL1k4j//5AWAPIppR0ZT1CX0=
X-Proofpoint-GUID: vEYHVw6RiSCc9syTB7hYVvERNeHK7fVt
X-Proofpoint-ORIG-GUID: vEYHVw6RiSCc9syTB7hYVvERNeHK7fVt
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18fe9e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=_FFt_s6FSXaiRg6zZrwA:9 a=CjuIK1q_8ugA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090025

On Fri, Nov 27, 2026 at 09:31:11AM +0100, Konrad Dybcio wrote:
> On 11/27/26 6:23 AM, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> 
> [...]
> 
> > +&mdss {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp0 {
> > +	status = "okay";
> >  };
> > 
> 
> Please keep the label references sorted 
i will correct this in next revision.
> 
> Konrad
