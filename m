Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801967;
	b=XUHfY7AYB3kT77Vugv4VCqX1hydcMgZ8r80V/E5eONlbQ2SL6C/CmbWbX7x1+LX+otwB
	 OWwz7+FFutVoxGRBISdsjiQkDTIlfoWb9A85mgx7YecAE0pi2zsZMUBT/WRr90oaUYqNf
	 70aNyJSYKgJO1myuIwFWU+z2aNbcCH2NS/QAjfAdT0qz+1GR3/+vD8cxwY9Po2axcfBk/
	 WuPfQI39F+0P4LtpFBmrjn8q/79XQSFyQIdVVcE655PTS59VpxugU+42Jgazb6axo9paW
	 tl7yLmY/dMTZ+2WWolb7vdDKWZ+sWFPaP4e9hsRywQHJ7QmOPmy1hk8QLT4DyLOmyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
	b=3nACv4pVOc4WamzRazy6fcFk+BDMlKZS9H63dzM90YCvT6OrdsuFFym6wupVTUut6/4r
	 Fk8QAPXAeng6kd3Q08si4KcVwkm7i5xlD3sKHgyUXvoE70M/86mrSRTeOG8ifbQ9+Q9e/
	 YPIGL7n4hxQnCtqi1bM2Q5AzObzRSSmIApQGYd9iiS6VQ40rFqht5FLTy6TOwPNGtv/sl
	 pbvJ35TT+/2y4TPDrk52oieOfRMukXPnHEhLSdQUaavbxIUH3iM0OTHyBnZcPQNzR5ein
	 PEnPcX5/EpsICylRyltH63LfDNC18o1jaPR9tJWUMQa4tFePmAuf3W2gEdpluWlknDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350CB606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aUZc3334600
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zDBBx1oFh5MdEGE1DIH+8TqY
	vVFxAcgTngBIGUPXxsA=; b=RODZYTWeAPS7woSUnhlc2jrQik2KhM+827Xat73S
	st6y7VCgfQ8W0T8eXlAmdjqv/M73NMUCvi3gpEOyGjXCYAFRbbeSYRRhjJryhcmb
	kqoWq6Rx4Cnt9CKDrDfkxKBiE0Qlrc6GlyR3TgapGDKCg1vdzl6dKaQ4V/dFDZ0J
	o1x7UTgLNkvhPmgdml2HTzwB4m4kZZKCCKEpeaDggDJlKdEMP1aQTf9/NNGEC92U
	djobHZJ0iGOT3yCLS7MxpB+JFjcfK/K2Fjaz/DGDEMrsmGLDUNFURlvmPg9YY4qC
	vXZzUG+X7XGxctsHuZ///wTMRh2flX/5qe7JEqg/2hhF7g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf2280e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:39:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539474efdso164648a91.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801965; x=1797406765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=QsW4CtqMEkZ6NtlNrbOXgAuTDMwouQtOltHmc+9P00gVA2T5m3BwgLZfSL1IGbMAH9
         8nKNELNrliwg2BnCvV3zi82ijDKegsmHCeCUxj9O0KijPkd+g73KeJBVjb0hDVcq9IIb
         IT3yFOINthtuR4yKcaX5xixmwHHXJn+7OhVvs9x7gqvgxfLHepLGKR61GuFXECL+9Uzx
         nt5VB6T5pkpwdpxAcpnLElfjTZHf4cBTrOql2uMM1m+zZN/hTCdVN+WZCi+2GI3010p7
         5VWS9VFxFDrEq3L+DItGRAVQaXI7FTK7XaB6p3pHutFMipAhJzsEFzOYq6PJEmkddIZY
         USOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801965; x=1797406765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=oRbommxxDB3w5cW9p000jht94/sumfNthfV0iHqQVcU63Jv+UNESGepZsEQrY8BqKB
         nudFQey8t3qClxfifFJsiLjlClKD8iVZAHrEwZfPl5br2SHOOme3V7ViEse5BXBvxt1w
         5adD1mEFusm32CWROFWnCgizDPA9TkRklK8D/zwoQGj3MpV1ZvQ149LzLhpwuBpX11ca
         m+ylR8cmaCql1Si0pheXyXA8b/rb8HIZnBJ7DaCQUkhGpRv9gP0gNLS2m99YNcP55LJH
         a4sYGeoABo4Me4d1TxJdv9Ihl6pCTEKsbxxbXoPmSb/YlsyxVXaf8DYahpPZElJPZqMz
         Ku+w==
X-Forwarded-Encrypted: i=1; AL+hErEnSVKak82pJw9CiaeP0fLnWSSfsp69/NwZgBtfB+Rp1fy3UjN9GJsn3E2sufcH5zAU7UMy3XTb0wit@vger.kernel.org
X-Gm-Message-State: AB4q+uEOu+fS23BDYk6e4LCB1Kwn10uEUuWKuExft1p87oelBSMFfEV9
	4AYhgk22oOo5Zthic3+8Ls8VDN+zMmWZEo7T2NNwXo6Tose9XYHNBKpaKB5O2awyQPeWD1WkwXW
	RjFEm6KCj3rScamvLGIh9KEpcmNsL83OXaiOg4ldL4eX3pbbH11JypgO7JPjGc93LTsDU+0pq
X-Gm-Gg: AZFdTZcu92JeunvgbTkKt1GFyE844vv46R/UHv521twSX+75NpVSk8WsSMa1XpFMYQB
	2rtUNCOyM+QdbGgEvUXU5gysvmG0ouIiMVvUWRDrZgusDWeCgsZyAtoms3YO+0LIfOKziIu75PY
	6ZMo3YtoWvKJLSVAIJkzaQnI4T120eywt/FSnOtxGMI+Cbc/P7sab0erRlz1HtLkZzWJ0QSICVg
	8m5G0WenRVAhfh4K2GYPJNbF5VYAkv6cxSBZWX9YU/DYAzj9NeGUJbkCeT1EJaP3h/DDz8C9uik
	lojeVKUu5RUi13UVWZOMru2R0QfO/Iss4IAZxrQTlVg5eDpguTwEsouDAMQFYbCMr7HOhhIWFEV
	VK6FJvHpsQz9lESXN1hUtCGl13d/xmpafFOMFY5PhdnBNzagZNNcAmYeDk7WSTqhHZJO4rmVtNq
	60f7Z0u8/jd5MRz+LAoTBFzkQwgy6Kn11YlbpPcCVqXaBfHddnXEZb+HjtHqYktFgRKYS5NBU5Z
	RxrAaSiMj9KHPEhYgP5EdS/jf4I
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148422a91.5.1796801965368;
        Tue, 08 Dec 2026 23:39:25 -0800 (PST)
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148378a91.5.1796801964843;
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed4esm1130343b3a.24.2026.12.08.23.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Date: Wed, 9 Dec 2026 13:09:17 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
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
Message-ID: <axkFpUgd572YC1ER@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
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
In-Reply-To: <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
X-Proofpoint-GUID: trJKn0lfq5FN79sBLuJyoqATwwkceq4Q
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1905ae cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHfECuqq727meM8hbzYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: trJKn0lfq5FN79sBLuJyoqATwwkceq4Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX9sNgLUJf3AO4
 g/8LEGzOeiKZNezX4FemEyYhw/zxxxADjGE5dIGtihtp905lXXrWV+JRRKLu7U5ntZkpBSRhVdt
 ROmo8Ozn/sJaEDuXESS9LqJ6yRTY9j5YxZvytM92rihvOabZaADDMdTR54Lm2wIj0UhAiGwhwPq
 363sPkrnnbhDQxeVHtwQEPuK/+9w9zIk47ZNHrqtA9O76eA6h0vrhXRS6VLaLcrfMpE21bcbkWb
 GCMysqA6J4OD0YTQFzmQOO3W79eqR55u282HOEBpIThnoBHqSQz6UUjhPsGuMYlkwlKt7u0E2HP
 z0K+S5kKc1riqymHRZJatMqNUJwtt9U3uKccChf49H7+NEBX4raKDXc6o0tajsH3Ly8ksewzDb/
 MQtfBLfOjwCHnxJm7lcNY8S2WjS+6JAHsmLaSSKWE/QNHPm1wnPdw7RmwycTh90wU/Ar5NU1dIi
 aIEwZc88CaF9MBCOW4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfXxRBhY+vLozFu
 tImsQRSShWbt6OlhyHRuga3RrP97N2W8rN2vqmCbljey38a1lXt4AN+XCGys+pU0qX+PuphKBzP
 flhurDGqXSgln0axUg8bfg+PEmeXJF4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090027

On Sun, Nov 29, 2026 at 10:10:42AM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 06:23, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> > 
> > Wire the pmic_glink SBU port to the mux and mark it as both a mode and
> > orientation switch, so AUX follows the cable orientation.
> > 
> > Tested with a DP sink on the Type-C port in both cable orientations.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> 
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.
> See also: Documentation/devicetree/bindings/submitting-patches.rst

Ok, I will submit the USB driver patch in respective tree,
I thought this is minor change in driver and could be picked from here,
Bjorn mentioned in abother series sometimes maintainers can pick individual
patches from series: https://lore.kernel.org/all/arsp-8KPqD_skD5D@zenbook/ 
> 
> Best regards,
> Krzysztof
