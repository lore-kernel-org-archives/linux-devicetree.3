Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252005;
	b=lPbc4Le+VTdPgl2xllnnLOgv0rRRhYj1Oj5MB3m/oaw5rp6JafYdOrJyRXto2ZL1LAkM
	 V1c2pTa9wGD+qveiMxHHKvqK68JEdAJ4GnsJ5YOze4wLIKNnJlTWFdIysP6vEd6/cCBIo
	 ++VUqIsl/c5Ou7fkI5TW+OYWKiENcp1THZSdr7VhlQievP3K2qE1t18p6UBMABgMd49hp
	 QESwekA+RccireS9tLizYguSOe8n+lMdo6dPOPg9RGnRxZzIXS0utmmnXjJ6mgK5l/PmY
	 PGOO03AvcuQr9TCOG70gg5XzKKqLNdyoraA58PeRFNmOvsyFKbhZZDWpLILHSq5CcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
	b=sMwmxs5iJYYVXqNqrNBikte/V33EMbPCFWkJCB+lxy/4946nfOwxjFXyN5tA56Brn8to
	 Y4te5qzgmaubDA2E59YSBAUyRCuY67VQ77SK8oLHvgJ988pNuFahsYwi4cOgCa1PJXeG/
	 tYdtA4GGsTrznZRaPu8G5En9xuZBq+bSJrxPB7eO6wUAbqxdvXbQegqf9NJPzIJdQGTD1
	 enx3TlnMr0BiIcFm7Tk68x3/uuIa/ndOZTfffmNrk2xyYt6Thlt8eS/g8WcdrnJTe+Ycv
	 8ZjIWzjOzwXFoLkhghkh8UAVeXQMwMCAUV5Vk/AHM2GSqT2Yw67XQ3mgzAwkUL/eMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSLYRUec;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5228606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5228606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mepxa8I2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSLYRUec
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHjGd2785396
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qjrUfkPgNi04qyg6KMtqdVRO
	ebVC1/aIsnA/wo4kR2Q=; b=Mepxa8I2lhXlABSAM3ezbTiDV2+iP48aR86Ghmxx
	lF2fMOKi3EI5g/lrxdA9Q8zbozDr1yWysGDrTIQRNyaKSCGpQGg5yJe2ui5mfldN
	4T0BvPBIpF8PbyJ5y4jEJSRPqylc1e0zsfqH5biLpNLMlFID1VcBqcDj9AD6OIfx
	L0q+ZBe1ztXkiNAJoMYXUua+KVtWkv4f5i31fxT3N1vpG1dRzP7FzdhA0D5Pdi7s
	oqwrXot5gyiwwECiPke8W6k3SIhrsqsQBr74UUkyH0br7aMr3wdJJko8Zfn90F57
	0qOcP6i5V2WrVtkmT+bEhxB0nNZXOF8cJiwWcGhRQdunIw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gshg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:40:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e5730so19926211cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252003; x=1797856803; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=bSLYRUecOuiN9Wul/bDEiRGLQNErFUAJy2yS0W82+8O0xfUg0nnEsozcMwimmItPXd
         5gcsFbc/erh0mzNIA2C8JyqWFoY7Wi0hOdezzi7GOOUBX3d4y6na8Os8lbbg59RH1lbI
         vZEgz+DVXe+NWXgDUWhPAj4Hqq8lBadbA1x3nfip2l4L4658HC7+XFfx84TH+F8HS9XO
         g4SCWFdHdz65decyeNCamBy3euL8wUHHjjAakqMDlV8TIhk9n4VDsid/wTc+igRbMSgT
         BUIHWsW5hVB3I/WlLCtjyb5dAEA/Nsb9ak1+AH7QkCiyTYTpFfcZCRVx97MKasQqDEny
         6FmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252003; x=1797856803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjrUfkPgNi04qyg6KMtqdVROebVC1/aIsnA/wo4kR2Q=;
        b=KJkA6FBhQpz/E8dzBousu+tOaax1m5esHNW0mgfZFG8fSaxAur/Phh4z02Pf4V3LnP
         JeSdpweUiW9dZSWxE3Kc91W/pn7vzgSf5tTgEgrEEzM6//JC/HOx+LiHSUrEm+mcB3VH
         Q2YvPOsCqRZ7NaHtacOY2y9FRgRNlFrb5JQYUjYd5y80k/xDoEFh9pf+sMtcjDIThuyD
         dJ9Ei99ts6HJTmK8BpK7yfhnFXUm2NhR6bByDm5Vkg5IQNvmMscuJhvm3GE4GpLKQkbh
         pauS5tM6o5RPJsS2nYiQdGgGPF/bTBKWgpj6CwBcUAIoN4rR7A/nU9JbNsi97LsuJJ8H
         z+Ng==
X-Forwarded-Encrypted: i=1; AL+hErHlDKc8BWAx+UrwaUqY4uG8dgxJO+2ZuiW7De1kvU4vPKOpd5DzyuVlLshcEribEXFTel9fZTCqFANt@vger.kernel.org
X-Gm-Message-State: APuU4Z931RKlB1YztFN1WxNMW/Sj2Oq8Jt4dQ2w41gqH/w536jFFsLFf
	Pn2YPfKx2z+CC90tBhAwag6eoY6ukin6xzSj/TPlilgHlNVO8CvDrffgDdP6B4XlkeBkZW1EVnj
	MAtaGJaJvvIAVAPJf1eGbatWx5iYhx07CnFK4IK7WqZ9xMrhwh9U2m5VIRMb1IEvv
X-Gm-Gg: AZFdTZeCwdur2WfHmfB73m1VBC4P8anLWTU1bdB3PQVZADwsPxc5qETQY8+pVDVpUZe
	Mc4Ytsg901zoYB50tdbio9KRt07Ib9ZPezQ0u4fgYHyQ3b2xl7GRQg3MpSXoZjVZ6Fn1ArRX7uJ
	d3M0igznBC5B4AQcWsQqO2mDWQazY2U+Qsc/4QPQ9dZ5YYgPTksRRImu/5fufDeEdQPMMzAVyn7
	gzWWN1mVAEbj4rYICsgnIT68GlxpfePfRxOPXemjr8Gis/7R6n7cSoGfhsLo7xu/okNDk29ipZ4
	11WLKygCGnkBxBlrwZWYsS3SAIwDiGL3CGLtaNZrjjDNjWdg/wHKoFf9+P0wkt4IdpbnqbJ7lJJ
	JH2R2gWtzhvSweFsSUu8wrOn1k5rDdtXiLrrnj4yUnI0q7dXrpJ+BC0syk9VhvF4NmsL2d18k
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368731cf.3.1797252003038;
        Mon, 14 Dec 2026 04:40:03 -0800 (PST)
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr32368241cf.3.1797252002249;
        Mon, 14 Dec 2026 04:40:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c8dsm1347884e87.5.2026.12.14.04.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:01 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
Message-ID: <czvfnrzl4i3cet2tygepo2yapfbu6bzkktoasdtxjdahthezsn@5rgdvjuu7esa>
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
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
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzel40EeK0yaK
 loJwIXa/6MGXgEJIfPn3StsXeSlLQBH9Ulhgj2y1GGwaI0mjpzIwa0Da9zjN9HPxdHkOP7qH6Or
 LnRUonlL7VKjk1HWrnn4gHpbNX+Ui8u8cwQTMzRLkEGDw86lLf/6x4CbvcukR494Clf7PLG3pcZ
 rcxx0Ln+GyNmNdIfQdqbFum+XottA03R81Xxsj/qYYyZDkd/9SAVh+DqNaFKGj2K3rudkcHuY3B
 TTv+oJrLHxZV1OMQAwDV7VArSl/HZYFdHCYV9Ibk/3qhlHnEIn31rxjEPHgD/8MW5LiRiWSGYQS
 CAXGCOjjKmoNZJwy5+NcFJlfUYOGcNehn1Qm4Ah3XGegpgkKs0qNkJGdx/y01ulVq++aJXOH9Xo
 C2J4ejHsg1lnUj6Ol82H5dnV8QdS0VEJzbB+SZIllIEbx3dxHHCwPQef8r/2zOyatktgG8lKdYT
 vPglho6DS19PLdsvHUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3NIvcal1N8KX
 ujiTxBIxIlUF7Lb/A7+p+J5F8PXdSfQNoTgtjvil3hhhnuq6DJuzI4bYf5YWdWzV9XokKn0xlyC
 MFYRtzVvANW+hJy87KCyC6iSTphqQog=
X-Proofpoint-ORIG-GUID: TaIloGNGdkhXVNIq_QQSV3JDwWzCQbjK
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fe3a3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: TaIloGNGdkhXVNIq_QQSV3JDwWzCQbjK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 21:33:34, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
