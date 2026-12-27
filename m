Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358409;
	b=VoShvXoS+P/AWAnG3153SjmFzbCGzPJiSWo+MuYBFAitYWQ3Zp0wXS5VbU7hh+G0t1zY
	 oa0ubt/LekMo6ZEOO+IPkWS6OMdJ3eoEoWLzyITAKEpGgyijhua+H5u7sSspx3tWm7QUf
	 kKgpBGXccM42rQPl7WKFxKkRKEpfjOK9SsAfnHA3EC0E9+PiTPxA405BTTEuVesBOqdj0
	 3m0eixKnHgUTyEZEAGFQzevoDR7IjebVs86SD/2QMqPBzHIv7pONiAkY3iaC2GOeiZFDB
	 fQW6EfZtXRz/uw0L+hbOlzuZy6pFO5OfOM4+powDzHoNQifjOijphaa+Qxb8kfHP9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
	b=MQySn+kcAkEEElmJtr8VFQUP+OWAcEDyf5+CYaC6tXd1NUzjALNcvRfwHfJVi2S6A1vp
	 sWPnC3tv9wrWnlMerckx8vXbtQbhOf77p9W/ppQdATSxavj9Hp9DDT2HTlQ6HWc89Yfaq
	 WEKNPhJCrrWvwifeqU+bAX29MuDX4yCF/JWNHePWWc9OTKD54hA/MbgzRpuYWsFPxFUfa
	 GDQoZAuyIRKvFtb/LJkmUiOPxPL+3MAEf56wPtLrQxs41BXPsefZ5ZVuzscU/PaMrVsog
	 cPBIZPh3HLUE4dSllDN1sCpmNNhzf7JLirUfjFyifcrCkOKbkY79XV8RguHCywR5JkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxHRWH3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHYmCWuZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A20606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxHRWH3H;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHYmCWuZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vWI2219332
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:00:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RfI4w1iVqtynWi1NIgekfAW7
	1/HHLv6CF8HIlkSM7Vs=; b=dxHRWH3Htfh+BTwMs+JyLTYD1MNqC3Az0lOUJZFC
	wugvVyK+YpwcGMwoOrlsgKIV8+j/kkfGUgXm3DlPdDmv5ogJ1QOZKEA/0UjUGprm
	nPinUYen31tn0YYAz+szhr0lt3UZgxc5hPX7YOtA5BgdsdpoVOZzUHtF/jqpU0jt
	GzRYFWvbg73M7jEAB4Q8pQ2mfO1bxr1ngXRiut0SiyKD2bqpbBpMdmQEYvBowudG
	/Lsviz/qdtp3LJ+VF9/PHxR9+fThjivRJDmOmc0XdRj0D9PskQ7kD60TCZzidHsD
	niT2zipkkapSP/2KbS7QSVAMK3xrfomq0AFZ5b3tgk6I8Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrj7t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:00:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so910504485a.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798358406; x=1798963206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
        b=SHYmCWuZILmzRWGCO9wX7W8emM2JTkQ/fcwlKeZbTIhFgMBhm2g1pYrSmHvuzfkaKy
         FeIPHDTVtUCGBWe8l9eQJxQin3bzopKYGIWZygBq6/loEsjM0yTOLn3S9LvW9G60Ocjh
         HDY9S8n1wHNtmCk5nTJvTtv8QIboOtDp1T9uuTC6Ew4gXYTh4/VQq4T/6GeEG+Xlg4qL
         3Up4xJbJS9567ksOKMxB34xnoNt19yiiov7nBZmElEw+3yWWzYljYz5sOOEle/eu5GCN
         SyVlmn97hIDTEsDlMyHp46tqAd60d2QyFtnk+Xwr9ObhqYGwq1uc6/3MeulnpDsXHtpK
         saHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358406; x=1798963206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
        b=k2H88P7Tk/qcsl/AoYdi/06JRgpKJk+znZ2h8qoZWrHwd14ugFqpYv757Nf1h92QMS
         cVnOGxP+vtQ7KnVNCH/xEsBpdFV8J7IOo704XGxcwri83PaQoHsI0bttnhZJ5hlt2etw
         zqBhOub/0Mdhons0lHGOeSMXvCHNpTMKZQ209ThVECDYqCZV6UwX/2X3EkFyK5GHCVFL
         5lQFgSP4HcnZJ7FG/jukh5OeC0Je/Bt8cLLHeMSKUbJHE9ugrLaCbELlgSsJNoqHhcvY
         oLtDOgjLjPDOGFZoYdLO6EKozIbdAsf6zyxt4vjDwpzSUvT1724PmfQ8ZrAV5P7Pvof0
         T0tw==
X-Forwarded-Encrypted: i=1; AL+hErFABDqHTpSy2P5GeKkysvUdsx/msdp82T+u6f1Dhofszv2MgTS67T9NVKnVhGcFUgaHlm98ugNn6PTS@vger.kernel.org
X-Gm-Message-State: AB4q+uE/91vlia4kKrX1frugjurTvTcRqW1zC5rUIhw24cm+JT5EYo4C
	CyRqiKm1oxZBF7hwKhSuObnBvKX10F8BpYhVWdYkkH6VuSyCjS2GQ8zF4BCrcV8+PHoexTNaUuC
	SUzuqvTgjltATHsI8XrvhH5pBI2Y/BVZTBDMasGRb/zo54e6/1fA5sJprlpRXIaBr
X-Gm-Gg: AZFdTZeAwnrRA33gKON3VD2b1A0ll8m4N0Yq6TH1Ixrd/EJIsB4PSKXc2RkU5RqPzuk
	FLV/LB2STKSL8sgc2/1wx2QgRH1nJxI+c1kW9AKCY4ypDHVKVTl1K2V3RpLADjDxAHryJ/Kv+Bc
	+NoyHUl+8pOVUuxiYiRgZ/+H3Ap38wJaLEJuVpxVWw+e299XeK5EeHGndUAwSHDH/96uxhtHPli
	H2Ng0jurZVFzbSKTn8/a1qgPPKl9I1qobQKN37MaleG9cQU2p9bIz8y+25kY/kKMYdc13aGAI+6
	LLt6XKcVbmhvuLjNx0cfEDHlNhmL6Lvy1kTh0YB2r+khZzenm+f6j33n+kSEjMcyJKLOjLiAxTr
	UmoAgA+9ONY+zGgycYz77zZQyLvKpQBW+eU8oXgX588Mp8R7eEuJ58PgMprpqRX/xRFxRNRG1zw
	i31Zfv5rannrVgzr6/xu6jJiPCkntVo8cXXsTm8Ak3KMDdOMRpxqwln8dfZCfj7kClBJ/wTQdZ
X-Received: by 2002:a05:620a:aa01:b0:956:2dd1:848e with SMTP id af79cd13be357-9562de0c77fmr2155237685a.79.1798358406500;
        Sun, 27 Dec 2026 00:00:06 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:956:2dd1:848e with SMTP id af79cd13be357-9562de0c77fmr2155235285a.79.1798358406064;
        Sun, 27 Dec 2026 00:00:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2e063ad04sm36698221fa.36.2026.12.27.00.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:00:03 -0800 (PST)
Date: Sun, 27 Dec 2026 10:00:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mingxuan Guo <gmx472@qq.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8450: describe the CDSP path to DDR
Message-ID: <lcmuftlczgkg3jpmcl7krmqge2judugy5ur2ynvkqdikrccydc@ibyfambyau7i>
References: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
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
In-Reply-To: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30c587 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=dZbOZ2KzAAAA:8
 a=EUspDBNiAAAA:8 a=RwXzsG96655chLNVQcEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: fjD_CH0w8XA7BjOASdqnxPS_w9MCaUx4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfXxP7Q3eV8MN41
 hKIbzf8MMphlBrRGYVfQFh02sZ62FrreWOsYzCi35a1QddMasKEcmr+AkEhspq+3AU9C0FgLI/w
 9zrnNcIun9ho5qFIGDzFasSQMXusGco=
X-Proofpoint-ORIG-GUID: fjD_CH0w8XA7BjOASdqnxPS_w9MCaUx4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfX8IhJ6poaOJdg
 hQ+dTdfoagUfASX/Tuv+Wtv54KNB9r4iRCBUiVViZQ9eE0AMA2K9lnKlQlreOJ6LZ9X/8Qhl0xk
 uSR762Foo5XgdEO/RrXxUptQFGlIGZWX4Ait7mHoJ33k6vvsMcKxiX9LwTKBEFFLw96amBimdOw
 OOT4FajfdEwLPMrnL5Kzr2zACNKGsLjOk7ZFN3snE9ZARHxvAlnwMIAOWL3OyleoqpflpfsZrxK
 CSdgCMMQJqLEGKKLm9M7YnX4DfeT7eMBknpO3QOkaLDl1YfCrrWdx+qseHNuDakMtrfx0bV7LLy
 kh7Wn6L1Dx7ut9/2bzxYrgV652ZKLtsXdDFU4j5JvW4+hST94cPtLWzAVEtEvJQow2cUYgBqQO6
 4sa9tjdvU2m/K6KG+oOBVHOE6T/dyShGw/mCZYG51QOwHyXvX6JBrzxTGjTbyfQq69YFBazgkBO
 1MtpPJxUBJ1jbZ9e6gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270031

On Wed, Dec 16, 2026 at 10:05:01PM +0800, Mingxuan Guo wrote:
> The CDSP needs a path through the compute NoC to DDR during boot.
> On the Xiaomi Pad 6 Pro (SM8475), firmware authentication succeeds
> but the remote processor does not signal ready. The wait times out
> with -ETIMEDOUT when no other consumer keeps the path active.
> 
> The SM8550 device tree already describes the same CDSP-to-DDR path.
> 
> Describe the path from MASTER_CDSP_PROC to SLAVE_EBI1 so the Q6v5
> driver can vote for bandwidth while preparing the CDSP and release
> the vote at handover or on failure.
> 
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>
> ---
> On the Xiaomi Pad 6 Pro running 7.4-rc7, adding this path alone
> fixed CDSP startup. FastRPC capability queries succeeded and the
> CDSP bandwidth votes returned to zero after handover.
> 
> The SM8450 HDK, QRD, Samsung r0q, Sony pdx223 and Sony pdx224 DTBs
> all built and passed validation against qcom,sm8350-pas.
> 
>  arch/arm64/boot/dts/qcom/sm8450.dtsi | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This also fixes a regression caused by commit:

Fixes: 11a44c6087c6 ("interconnect: qcom: implement get_bw with rpmh_read")

-- 
With best wishes
Dmitry
