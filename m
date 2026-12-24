Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094691;
	b=BRMdhZq8rZbe3o1eC/AihmdwVbMjj0lUDA9LxwYwENK+L7UJ/Z2fZDknbZm57j3Nz1/3
	 G39HOdkBNv4LH5c8fG7nQSSWQWnD72zyKgEaLmxDPRzj7NNfd3CGCSMqG7wfMWQGNZJBy
	 9bfFkwsJWZimQICB3R4uMn8JiBHAlmznc2E+Aopdh3ok1i9ZpgtRruOkoSGfewj7KcSJg
	 zi9fS+v4UHEv9Ks1AA7JlhtT5p6KI8PWeMiUO3VjrDkslx37ljrTRNRQ3tXf/xdc1ZxqR
	 cHDb3k0WQ5J1c0jT7A5KDltowym+o8RoJADmgo7fe+feOJ1/TEleTnf5tLkGehaSuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094691;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
	b=ZQsoTYAeFu5udapH/r27PEE44NIa4D2drxNoDPftD7kRzu7vD57XMX7HCHd5FJvhMOZ/
	 NnNYLYK38RamU9UkGDy9SBL7Hih7PMMAWaS1ZGPMk5t+LYflI0tj8joggH8lJMdGqAwGA
	 mHWzWBqRZsZcFgeDDRE4JGRMuzis6G5Vju5M+TSUiglE4GRWl7uGv3LehmTANyAd8gpgf
	 AzyMb2AMReai2/5JadGbTtCkPlhlP2DQK+XZNalmtpXpRo4DjTQm35TsH9RS8r/MlB2Ga
	 IzskB9f/GZHLpSchC3w9kDMG1sHdgcFbr/mTO552LQKK/yWX53dsWlFxWoZZuZsgSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA15606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+PubFdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCwoCjUj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNVC518966
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dyV/HKHnvGynU25mC8lNJbi3
	9osKNf2lniQZTZ9skdY=; b=b+PubFdpPhEv0dwZ4LPPwmE0kRm0q9uwQCGl3Zoh
	tDkF8krhBAdgjDn7mCwJKgVVOXS+mEEQPAyQ8yGj0cl5c/I352eQGsx15BY3Afy6
	QiVsxSijNb/zHaFkg2o+XJ8MI2HrleO+cNx62XIFtmv/WSMu4+hXL2SU86w1fWIF
	A6pDffBc116mP9ZkkzjaVhvXdXHXPhgLan2nJKDuX07EQYc3WFwLCU0SV6JlK6qe
	ghe14lBEUB4o6Dmk6gWz1OKlkGhqg5aIO3V8X/0ygLAOWoW/IE8KbHnEW7efAtht
	gsNpWH054gJlocNLh9KciDFJ8bmNTDh3227Tr13tqWY+wA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsndp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:44:49 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e83e9a7b5bso86490b3a.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094689; x=1798699489; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=YCwoCjUjVqNCT2vIubKzJ1Clsz2Duvb+VUzku8hCqA4w4lbkcg6Za+cTwF+4R+Gtc9
         Ipg0Owy6OmsJonTBgy9lUOWSvdWdZY3roNKDVe71LXfiF2RjYaOsfI6OHGmkyFT8DvmC
         j99j921/5poBZCSHaVvV7MkqJGET3xQcL6vQiQZHAXc7288AV453twvBRz12oCudA0E/
         nIzRMIOHUgf8uOC89ROGkrYIQ3mFL2a3qitQ5c/juV+VjunBpfhFh7UAwcIih1VAd7ox
         sQgOpyuVl+c76UWOqLa87npPdDm8eeY7miAG+QnDQgKTXMgnNMTccZ/yf7DyXwVINdXC
         smJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094689; x=1798699489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyV/HKHnvGynU25mC8lNJbi39osKNf2lniQZTZ9skdY=;
        b=vFzWQiQzwfW3flYg/DT3Pni3HQ8g1DBNf3Iyh0/LSIih/UBXSSYgwJJA2iRlPXeo3f
         u6O8NfsQaaYVXKTGoERGyq5c+MJ6VL0nTxMzVla4MK5xNx51QudvRaKl/KiCa3v2QX3g
         cKtZG+B68ThSD8ZkTE7qrWdKZJl9gQj21HuZ+rScrueZ2jprMEqHGc+i1T78ng39qv8Z
         Pa5DZJ/Z2C4d3Sk7S5iDb6NoZYwi0+x6AoFiPyBysxjpYaBxTAu/wmuAtyGe4gyaQEis
         qXEVzxbyS1HZ4Gy3mxarpShxqAUWRJSz1dyCbeqU155t6B8nfbFkgX+ZLeeqMpl4MVGh
         8UpQ==
X-Forwarded-Encrypted: i=1; AL+hErEebXhGBn9qFRlLnwS35NPxkUOuLr/EEXGZrQDokL/G2BO412rJ+/8oJ8d88HaXpZhO4pPPi4Yfg9ZU@vger.kernel.org
X-Gm-Message-State: AB4q+uFE2nEcBYOoihlg02kYADDBNoKfR3+nKABsLXFz8uPLmaAnhws1
	4+SkXirBY6ZAJJw8Fr9N29USYlqg6dK1IKgiT7gRTf1oskxGcoA6Q1TYjMbYnzb5TSottr2ZUDW
	bFBDYNbMPdPbeG8gx2kbW0pd/REpPiZqreMlm89zA1MbVK6WpHqGKLvsGEPRLnK4Z
X-Gm-Gg: AZFdTZdnpye59qlJ5sV43OKlijDOnf1d8Cb3UBNq98d3e+rNgW2l0sO4YhVEGGArcgQ
	oPgpWbVmTKqxmVcShrc6Wmeg+zmsMZsGC0MAZoG8g/pc86zjWqQe68nxaqeAoc+dM5MuGaHLydf
	cA82eAjPny92evxDMjkd8CZIICKhzdnyLIt3zc83zIMa+9dkiIbvGBOBUIFQ6JN1Em+MJqXRqDr
	ad29CD6mgRWbBdAKyRtfSzdzaFfkm39tf/W91dwv8lbP+27ChYYaX5KrvqHlXhAZQ032sh0M+z5
	l0OfLpMEGxB92q34CSTey/LRfLz/vtuguxrhFoxPvJlAFELooiB2RwK5m4ctjxHv/mLSeIjSMsX
	SJp4XMb75ho9sWZ2PFFzVq3bUrmg3eK5ue6kXhf2VfsKOtaR7XSS2vTxADI6e0lDpZUUmx3un/R
	82GYczkQkj3cVP+YT10VC/WECPRQDsZmSbOlf7EUFtpu/poGyOh1UEW6OBWFFX5jDy1oVTvMOrI
	FzoQsXS5HJhtitKYby5P1sDSoW3CQN/SYK1AxuG
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774649b3a.3.1798094688728;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr10774634b3a.3.1798094688333;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm11830480b3a.15.2026.12.23.22.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:47 -0800 (PST)
Date: Thu, 24 Dec 2026 12:14:40 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
Message-ID: <ayy/WEA26KFelL76@hu-vishsain-blr.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
 <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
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
In-Reply-To: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX6/qrf8ZmftH1
 gsnio+L0ZWi4n1CCl9lGYYU2a93N86s6xRe3js5SGFhTs6/FuIibddc18eqyTEgMDM/4RZMQp9a
 E5TaS0lETH6eA80JaG82+DIeVTql8Hk=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cbf61 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=85VEYsVFj4Hi-_p-SGgA:9 a=CjuIK1q_8ugA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: mpCvNw7RNmcW-hwwscaIEPlsx7bc_8jL
X-Proofpoint-ORIG-GUID: mpCvNw7RNmcW-hwwscaIEPlsx7bc_8jL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfXwTRUhJNeSgvm
 ppH8ujd3WJs+bwdr5m64lgv2Ax5h6yXF2wsY41H2t1XTVHhr/ymggAKjlek+rEpxKZVs/qKPg34
 p64QB6l9IBkBvKzM60qNlyPdCqZ13XqtoZG9Hfcs4AXXDaccVQcye8vg1RdTDXRlJTofv+dwG4f
 l00gjAq3U9FgGPePOLGARzKBscLV46xdeMaFUSnm5WsI1nmqScX+IC6Q8WvoYWxAh4f5kaWPPd9
 3LvZ2KqTndp1Rv7x/G42DtfmFdfvYXJ/3EvTBye9w6hbur5jCxPaSBHIYfOJ8TIXKPa94rUYmNE
 s4pCTvNV8aNDb+6f1kigYX4PzyuFahoqqs3Tu7wl28uyjLQQ5cMm6l5zBcsiO45KzLi0q6mSnyw
 Cuwb2k/sfRIray+N+dtNLw3Q8AYl/ey82n9DPp/6pJmJnhVKMPUwj/Rlgs9ZYxFB1xFh+a9xsUl
 JPxtqu3sDaNpfkGsIqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

On Wed, Dec 16, 2026 at 02:57:19PM +0100, Konrad Dybcio wrote:
> On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> > From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> > 
> > Add the device tree for the Talos Lyra EVK platform which combines
> > the Talos Lyra EVK SoM and Lyra carrier board.
> 
> [...]
> 
> > +&mdss_dp0_out {
> > +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> > +	remote-endpoint = <&dp0_connector_in>;
> > +};
> 
> No HBR3?
HBR3 is not supported, cross checked HPG. 
> [...]
> 
> > +&tlmm {
> > +	dp_hot_plug_det: dp-hot-plug-det-state {
> > +		pins = "gpio104";
> > +		function = "dp_hot";
> > +		bias-disable;
> > +	};
> 
> This belongs in the SoC dtsi (like for kodiak and 7180)
will be moved in next revision.
> Konrad
