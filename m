Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628497;
	b=sh9IFV8Q3dfxeQXYrGQDGt6rqE61ArWj49iWg4iNfuj7+BYz28McO1Rm5wa3nDQ47GRY
	 vdLt/jEAdiOWwOgPZjKARnDsvJOW+DCIjnbe1is+KSKQSvB1Pb4EHdOD/WRiNIBdM5JI0
	 cI3flMZ/SRg9wNRHb8fb6yBHYORk4ZiNajZrZS4n7ksfJ3dNjgUsNiSN+xFrivanGSj8+
	 Q1vg0RM6tphpuaGwU/4K5dKDXs3sQE+H11LWyrGU1vel6WDidqnDlJ86pdH4cyf89nP4Y
	 lkbfzJg/lH5DcEMVaV9veJGlN6S8opNbZFNgc1CXtBFX2mvTkuk65qXxsF6Jz1o71UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
	b=iUfSIvF5yyHL+IrVuOKjy35NMpDlXJMhDRMPKnHMa/TPhv7JSwiGmwhry40tPiSa9DJw
	 1n5OMysbxDAZxuavqy8YSLgsqIp17Wg//s7tl+VCAmtt7mQwM4EY3yjFvVrveJrOTrMrs
	 m2ZBT8mriFh13BhqQZi/OhBCOQHuuxruBpco95MYZLPHWcFc9hRh7/J1SzUMcJJIhZR/3
	 sOLksrq5A9OcpaIsoizINOAuDYb5zWSBZAFKcgY4fGhXU1uhURssrUoIYw2ccRZYU2fdv
	 3anoruvQmKLewCNC8l0DG6odIg6QIt5CeXwCdSrftzhjEyYgh00hLlHZOdCD2D/hMIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CADF606A335
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CADF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jupA2321787
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 07:28:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Sv9AA3zhy0VZZS7zFlnjAzFp
	ibxrC3UId54H8SuPjgE=; b=UNz4XRNneQBi8G5qlQ5fc57Y49qG35IM03p40GAC
	ukqfFQua/rnHAqDYEGvrLubaklZwtQ2cXISPynZcHaZLKBXbniNt8y/XSegnA7Ho
	OWe+xLMxXlgGAvxvt13TaCdRWDdV2M22AqxHgYZtHCuvluQ4EnqgsMIBeHsitYqm
	75BBE40oh8HZEzp+oZFDJBI4anMwzCG9z5H8YM9F38nBdZnCiRLzQ3EsFbFP2gMe
	HlRX0eWpQLco0o2iqZPgTnsbv9pfF+NA3GH6RvbWJsFyw0BjppYl/8NsriQcA4PU
	EepCpQE5zCjmsJq9nrp0JaJD1FQOAHWUtiMe3BtMdVFcgQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs68cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:28:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso9690755eec.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796628495; x=1797233295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=ZAUTt7O4yLA0l9ms8qHKq3ldDJTn9tC91bgT6OovxQuQhk0pLQ0ispNSAn1vKLJuIn
         Vp8PLukvwnodQzVBV8FSb6gHOZUQwR3YB5GN0nAxtehIHtogbzEFIfIcuI9l7gC1GVrR
         1DkF8N3wOv4MnD1iLsNMNA/CvB2zrdA6mXt1DWPBXDyhtrlqS6gkFeXBx+3e/At5Qv8g
         vZOsnhpNyLE+jCBL3KU2fvN234kZ1B1DCMZoA7y9Rs86/sTX+z9vk//U+E4VhvyvHXQP
         lCMDN88SsHYyioM3fAL9CUrzxupUwOWSWwiOjPDCOrIEWJoA4QX6WWnmyc9OMIq5D8M4
         u+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628495; x=1797233295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=mcl8z6/zke8BDOnfNQeixIM0jfkCWPO6d4kTNYZBeTNqh56Ka6z3MxkVlcw2Q2XOYd
         ZgQfb//mVsH/6eVkSLJqMpIkrlG1uN5Z9N32PLSDkG2Vib7Tfj1rxlqthGZx44mebFpg
         Dt1ATg7oFJMYTG2yTGtWQxaehwb92tUVpYO+yTN3LPh4urQroqFMdXU40rV7KQ9gTDur
         cSFJGHB9CfED6wbNhlSGhpSDsrAb7rQKQJOQwkTzB3RXX9Xr/LBR42/689Ktbma5KhSH
         PPfZzOQWjhLFAWpsSokpA5CoyOT/jbB32mnTjVIqJfM8q24az9bpcu1F8GcbQzpZJTWE
         mIHg==
X-Forwarded-Encrypted: i=1; AL+hErEvfskRgaxP4P+NivjxR/0Tmbr9jGtClZmAk5v+CAZTkW+2njOc6P9nPoPzqc3AgFkY3M3nn2mQCXWy@vger.kernel.org
X-Gm-Message-State: AB4q+uGFh9kz62cQcT5+p0kaf09WUZ6tKe+8WD6WZiaLmXfthq97XYBw
	F5pyFV/TPpAozWC47FQKJw0hq3/sVWwBUbQRffQqCSvOblZ/SDpmOL2UzQtIOiwYRLukLWVVZic
	/VKGvbgYknIygfhH5q7mQRcdIxfWKnAM6cCOCHCf54H1+mGABxKtvvQ4gKPta5I4n
X-Gm-Gg: AZFdTZfIaUd5NoJ3wMSzD1Hadjorst3m+db2+fZR33HvakvBXo7t5s2PalRth5+070v
	b0feflDqd5KpkPR7e7nDctX89vkw6XRWkXmRgikzX5aa4iPlBSpL9LxBZRCc4RcnucUxlMWQZ7L
	jnNiiKCx2y4BK5497DvKNYWA2/0QTlw+zHPubKt7v8m0d+Ws7PQn66OREE5K7efT2qiT5GNPRg/
	dZlZ/NjbOfwgFM8EmBhqXoWQ7DydExjAyoYaWfwCqF0zvnMkcMMgYhgixd9StwQwjQPc3n2XlPV
	tRYv3VZ5UfLMnXPipKoVYqSbMj/M6RvUFtwyO+s/rW18aH+3OlOy8BcGP9uR1uS8R0g6s4xf2nH
	mR8SHeevierACsZ23jEsM93M7WpclOb1jQFN1Cs5+hGsww7dIXma3cSY5J+AtPtoMsIxn+rM1pL
	0P8fxPDwQ55wwFmtees+088j5vqAgj6u9B4RVu+EMKSUbskWuTqskIl2J2smIOfOaXw7D8C/VzY
	RakPA==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891602eec.39.1796628494805;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891573eec.39.1796628494102;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm45779844eec.21.2026.12.06.23.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:13 -0800 (PST)
Date: Mon, 7 Dec 2026 12:58:07 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
Message-ID: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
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
In-Reply-To: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX6HO54uVflDn5
 ddU6Jma/i009cGsbrQjosD3w6ZYlEEgCmLkE1h5HsAESMMEqpt9VBBtv2SvsG2dad9gkTDtw0hr
 6Ma+14TE0PY2ODHLOISMAvoB8MD4klcvXRjLmGJztyLyuKjmgUgFc1TEDSLuhqtSKn3eP3s3FGL
 mx7/z4BWAmAbA75ToyYHdZ0UNKg1pZIp6RAEBUAQY5j31rTLVRKjJbeuebpu8sP8/1KjZt04C7e
 DweDj1B8F5k6Ck2TkMIE6IdRBXjMRuxf59vhKsP+luBi60qQUfDlca5hOhUpc7FAg4T3jfvxg+V
 f+t/GZFovsaQ0LiFgD7Qm/Cp+4+dsvuz8wXXBBlmC7wFyHf5w6Bbrm6EQulx8GNF6Abod4O/7jg
 LAt04hHT20ZfNv4+bq1sot3FsqXt5OZw5RALil34PRKHUtbPC3b/YTanzQN3H1nDqHK/uuPovQj
 Eeu4VFYxb0PqPm9Zq0w==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b16600f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=3BPsebmTSuYZv4fleqEA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX/Evbf1U4B5eU
 Qjpv9vOIAKludYZkjxWvyy4mgjI4trub10BzbqGdefut9gPuvkUbWYGuec4JlM1wRvCcARSNPEz
 sSl22G9tJAc58UQQpovhxQ+DIjlOs9E=
X-Proofpoint-ORIG-GUID: vsVEXYzEgzJZs1uFK_WFvx179fCuNebp
X-Proofpoint-GUID: vsVEXYzEgzJZs1uFK_WFvx179fCuNebp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070019

On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> > Describe the SDHCI ICE register region and clock, and enable CQE support
> > for the IPQ5210 SDHCI controller.
> >
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
> >  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
> >  2 files changed, 30 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > index 43cdb981a4ba..aa8b37d837ec 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > @@ -22,3 +22,7 @@ &sdhc {
> >
> >  	status = "okay";
> >  };
> > +
> > +&sdhc_ice {
> > +	status = "okay";
> > +};
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > index f3d688fded80..267255d2980a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > @@ -164,6 +164,14 @@ opp-1416000000 {
> >  		};
> >  	};
> >
> > +	sdhc_opp_table_300mhz: opp-table-300mhz {
>
> Please put the opp table node inside the ice node, as a child, so

dtbs_check fails if we do that with the following error:-

arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

> that it's clear where it belongs and doesn't pollute the global
> namespace

Shall I rename sdhc_opp_table_300mhz to sdhci_ice_opp_table_330mhz to
clarify where it belongs?

Thanks
Varada
