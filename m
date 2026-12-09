Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806654;
	b=YZFOrHsFd8u7KoND3fdFizJidYdq874ofE4HXZTaa8xHpIV8s7vzWKIDtCjqu/HUjEuq
	 ddwySoeDeVqtYhdwPoNInvPw1aVXTo81n4BfpiPrqBiYO6s4mNmBHYWrg3Qau+hZYkPnH
	 oe0bWhBaAc7HXF//JDebVpQ7akqwyEULCjq1tNVjcbyDm0EMZBdSCLrn0J0VtlJTQlu4D
	 BXGuwWBiP53ExS1tohHPq0NeknS0dncFiFwKMWnfQPpNKUewenDLw23Plw7Ky2LF9Hv00
	 EI1PCw217qv/F6s3P2jKehHVasBk9jQ37nFCmp1H1mtwAWgkagr/BLWwipAfOZ5NMXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
	b=tsKuAfT0xxJyb3RkUaGrMdl/lchPOcmZeFMSDJGTa8oFe98HiQfgno2c1qEpC6WlOaBs
	 c6eGcOBtDMYbvoRvsMRt/JWUCB27z84PbiEsEIYxwZRtIqYCifUafoNfIEztF5HquuyQP
	 UP4wiBj/UUCCd+Yzn0LRIUqsAhrHwyLpN6I5ZD4j4QhT1kbZmebgKHrmFRzLkTSQTP04x
	 cTbSRca42HtTvjzNvBjdio7fvkgXKGGW6xF9PoqFFqpsFpGDHpK+YNPWbpXP1eTJXSmvz
	 zNBscIfvDg5Jelr3m7eLd9DPqvkuLl3CcfxezrRyaTpYxFUexa4lHivnZCUOy07nLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9AB606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9AB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZmFZ1928937
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dq2yCYfQaq4XiJ2dLNYnMgGM
	4wjznDx8Lo2P8c+68h0=; b=K6u7g2pCWKawdDPFbYta4Phacl5DvJAmmIVEtZHu
	wdGOasGFa0yLM/K1FeymzK0h7B72KZP01x7DXkljkX8BeZLZ7hhkQdlAO6ItFap7
	M4a15T0GASK5FZmGC/5sXdAMoD6B8SnR3x9/Vkcbo4HV8tf23CiiS7iFxt2bjSDK
	xD3tfwHQEgNPMXASNl8/XeLhRro1s/dV4jf059pjKcqlnyKONXG2k33f9pifm6Cz
	OIu6+KF3+Ze0YaSlnTl5zOCpHblZyTc858I78nov6ierk9MEiGMAy6F07Zl10rU7
	4ttHaIeezP4lq+LSE5sWauF5Qggp0vomVaTn8S7RRh3IPw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgd24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:57:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18ce399f7so122231b3a.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806653; x=1797411453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=W6X8yYuyFt/8e8KX6/NG0dUGHfTYeybz6KE5XeRnPQbYLPq+c8YuzJ1t2IEI0yTUN6
         Plj9Y5Mm5uXl/vOyhdo0948xEJomxthgDz8zR24+RyfmonF8rCvy6Xzxfob+ta+wdCwh
         QgML6uLrkbDyd9jNFKZ/6tEn9bm2LCDapwHeDe/rFV8wvRhK1Z7elH9WKmERPBBia51s
         G65C9RYnmgBxHcHXmm5KFmzO4AuAdWEzZo1+4giRLQhWDSQ2bavuNa6O3bqBg3tr5NuE
         e8q1efq1WQaWvk9QcCthHWIt20e6cHLbukOiwXoViBm7kK18is4q+Xn6RK2nu85/egiX
         uprw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806653; x=1797411453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=Kh4rhmQiM4xw2Frjr0A3ZqhtYcJmyzn1eW5jiDI0IJpGmkSDJMNAV/OTo2M9PNpLht
         S/xpTXMYqwyierdg5RG/HJjW9U8drX5YuqKfJhvd9LbEQ11MPR0wH7QzSiF0R46M7yr0
         KZXI2oHG45nlGRJLBl4c2U7Oni6Rrnx+bNbNEmOoxzU9uC07rTEBgvqKW8mya5QfkUap
         b8nidb1K2I0XLB9PI07KIr8A8uAYq6WbEwRlFHhcmxK4JSQXJZ4ywNOPtf9aqvmM3c1x
         doZx2lGdjOZUmFnHgmlF5xEcdIbKpwdmvroEBmo/sDno/lmaYrR5/LvjIXKLWE8HMgWm
         B7OQ==
X-Forwarded-Encrypted: i=1; AL+hErGAgezogKsyqU/u+U75RqQhoyLROSTuzAQq0qAURTX+CaqX95b5pljQ0p/l0Nu+FRzNcZ4kj520iJab@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZ6xIVNc4Eowz5HLS22Fh9Bo/lzVeznrmZUAN4FvaT5167iv4
	UTfvHWi+/oq/+ZqRgqJbwxHyTt8IeI31Msxj0vnm+xUhJTLoaWCOB+L10gVMGKA4IrTBKvq7mYN
	zhePUl8nrmaNmqkRzIvhn9vM7w8TU7KX8RWUPIBqB0axD9Nxbw3x/87xa8bVK3a30C3Iz5c8u
X-Gm-Gg: AZFdTZeT3feljnmFazaEq79bgNkhKlTsy6wMBDumk0J1fNXBQIHzVzrUyohZ5sr75Pw
	coLf5dTS9FztUFz7BLjZkmn/T4ul95cNKt79xjUekUW4aW17K3wW/Ymtnpi5UZVGDOY8hWdlInF
	/1uzoczeljdZXSlkGGNqiMILPU/PJAJGj6inkkPkAMnyrHC5VjpPeySKqS4S2dw+zef+Pd7lcXV
	wZ6H4WLaeb3Wg9sKInryJVehAc3mK3axalrjzGBOFlZTnO2VWXPRoeZkMs9kjUSfVV4gpywgUyl
	j4SBZHDXBDtslEO2OQkp3zeh0766dL9rqS24I/s8iVrMiLVgrxu0X9JF0yblPyF6xtRAVBZnUxz
	iPKG38yrPOeedYEL/Y9F5iSNPspPiJzt4f9ynFs+tf+Imu/RaHSvravVrL9grp5oFe2pueMYTOF
	g1DNmp4gDBIzQziWrh92KAkB0fXrtt/pry/64vZzJ5VHg62UJEdHYck00AdKykWPDcurhqqBhIA
	KG8EaXfejuvSjIcY5nJkiDy11U=
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486891a91.1.1796806652561;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486859a91.1.1796806652122;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b882891d32sm1255848a91.1.2026.12.09.00.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:57:31 -0800 (PST)
Date: Wed, 9 Dec 2026 14:27:24 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
Message-ID: <axkX9BGO93WYlIag@hu-vishsain-blr.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
 <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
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
In-Reply-To: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: ZTqrV2wPftLhvUXFzGxGEROIIXSTSxDB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXxiZBme1Qz9em
 ILDe6sxMYwYwWPmk/Z/oMjnajjmegXTPtPX7kjx0sqgJi6ZB9uJVrLFpB6lo0BkwsoHM7Zu8Xlh
 Ri3ahU9Si9p7/FQN6gGb4kSPGyjkx6bjtPaP0jFVo3ijNw2MRejKaYtvY4M5hwQ19LCkJY7pewX
 A9hyevnJDt0OnyQfVWLsTqIkmoxPx97BACVKujwwC1mi+2Wwt51PUSe2DbWtP+uw5dStketjer7
 WX2Ij/2nJu7Ng7PJttMl8wG8frFVGH+TnG4qvd3tRqgfMKvKVBBJ4O/kpPgEV/SImXqjdmtuvjW
 fR73vDUdmSrZnaIIyLitG1eZftSXAqrMTSyrQLIn6zNwYKswY+i3JxtZKkWwrpZVp2qXc8hhi4h
 XskMuYIgF2KWbkVscqKeL+TbuYCpaY8r3RvbLMoqhUpRHIoaiV/ueR/7ZmqbVTNn/O9+xJBb3sR
 xgHMff6fiRCzLp7a5QA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1917fd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_V-EUoJA3_w75XqE080A:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: ZTqrV2wPftLhvUXFzGxGEROIIXSTSxDB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX1Gy49G7loKbN
 iiidYZ4ndAbr70Q3Q4tF/WoTCu8zbA2+ye87XO5aP+jxrb+hmN7rjwjykZS1IP+ctaGRF0dKdrZ
 X9CFcSSr6b4Bl/flVx2NED3zO63AtW4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

On Mon, Nov 30, 2026 at 12:36:54PM +0100, Konrad Dybcio wrote:
> On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> > Add the device tree for the LeMans Draco EVK platform which combines
> > the LeMans Draco EVK SoM and Draco carrier board.
> > 
> > This device tree adds board-specific peripheral configuration on top
> > of the SoM, including:
> > 
> > - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> > - EEPROM with MAC address nvmem layout on i2c18
> > - Native DisplayPort output (DP0-DP3)
> > - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> > - ST33HTPM TPM over SPI16
> > - AMC6821 fan controller on i2c4
> > - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
> >   or M.2 M-key depending on dip switch configuration)
> > - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
> >   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> > - Audio playback and capture via max98091 codec (Tertiary MI2S) and
> >   VA macro for DMIC capture
> 
> Sashiko has a number of valid concerns
> 
> https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com
> 
> On top of  that:
> 
> [...]
> 
> > +&tlmm {
> > +
> > +	dp2_hot_plug_det: dp2-hot-plug-det-state {
> 
> nit: stray line above
stray line after tlmm node will be removed in next revision. 
> > +		pins = "gpio104";
> > +		function = "edp2_hot";
> > +		bias-disable;
> > +	};
> > +
> > +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> > +		pins = "gpio103";
> 
> Please re-sort the TLMM subnodes by their pin index
TLMM subnodes order will be corrected in next revision.
> Konrad
