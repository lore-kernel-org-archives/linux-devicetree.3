Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642978;
	b=s3dBMVWFi1DeSHQM9ScKRjQmGEUc+Nug0HqRNwi9YuFQdWaJDCebF9Uy8H32ZkDpb8uY
	 GcAbf1954ea7s7ey1tcopE4MhUU94pich9S4pb8otCCUYOzG9tT5QhXZoBUKcq5YjRG80
	 AMTEwmCnkCAuD+267wh6RTLag8XThjJHBvQwUGB0VVLd5fgJWGRWb88NlMuaxbRq2vddY
	 3C7U+VdQqy7WUSP431nJ42IbJ6fo3M44H2QkTcjmhM9wK7zRHeK80hmmaaFOdcpyUAIRU
	 iQwQocXIBaGhizjpPxUguaNYEbgUZDsWU8IKQiLs49oQCAzLJz+ST6I1D1U/KnofDLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
	b=MOU5d1Sh7den0vcRETFB33+dP1k9QF3KIsSxu0eRrwSurbKEmAIGXR6WEQwPUnmoK2W1
	 oFzP59M9C0I+TcOdRoz7af+Ap3qLiBNtwK5X85wHpmP2KmGitcFQtt0z5LguJhoRzRRb0
	 YhxBw1AHmcvyikFrPbzuDuZYvLUdF0QnbNsnsIvF93DMc0JmwvpL+o5MRtsuzTS4OjfQg
	 Myhfpsd7mir+FasYKxgAWFiXHhfzv1IyngOKSM2ukC3bpr0lsYxLd+OscIMgEGo7Q2D6f
	 1YsZgQMN39GYM0DSdYqrxzIyNDTBmCfDOXbB8+g6b5bCL8nsL+yhI2W0qgjbUBNAT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3742D606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3742D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0h1Bi000607
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9mISpGUNUY1
	q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=; b=l73JsMmnH0idBuw+MNWTSIMlaw+
	6pFWoG16S3scODYPWUbgZsu8EkW3gA99oI7WEAgF3Eg2rsBt/rJS1F5Hi9W4EcXa
	+3/ANmiaEIuJqeYpiMOPFFwXlLLXh8gHXOAsez6jCcV3hWF0uhBdl2AgGbuHLdp/
	rITI2IU43HNGbuzE2pOu/eJlDAAfGcDcatsfJ8S3WwI+jtbMTqGKZA0YilFv8Vgy
	AbZfuC8x2l2ZKBWC0KkXkLUQgF7N9MEfGe92XS9jF+2uziCmREAmfW9737ujew1m
	Cy8BNooepTFB1lOLmPkHq+69u2sJbfeaUfVnx3c32GsUydAOVWWP7uE9f6g==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer2gg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b74d3a1521so44719827b3.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642976; x=1798247776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=IJH3LL1NBvHnS8LUDUA+jdYDaljrVMw/iEE/Tj00HA8tM+LqVdK076ewomS2EBtt9i
         JaA33MzLLb+qOFder6X2vIyJCyNt7KW2hUh7ESfOwPmayoH4nDeBNzDoWeb12noHFvYV
         iwCmsXc9XkDU8UQ2xTWyxaiXBGTjDrNEHiww32PVWEblq6JHTuSY1ZHNccBsHVIxKVAi
         wrtzmQfVT01iDRVeMzEOk4wWBjutwQkHaAnddzkk1g41m/o7N+yhYoLJEmyqi30axcLM
         XZurJ95OnVcXyK93p29aCUq6eHArzGo7gko0wuONfIiYzBN6c3y4461FSRoIMJ1jzM/q
         ZD1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642976; x=1798247776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=nHqpR8N4nr77Pfc0QtPF/ruDMjiNTq3FCkRtDUVTVwa3o/GP6wjO3MMy8X61EyIL9U
         zS+d4B6w7EewqWeX71Xl6aW33mLpLVwlkw5tTTLVRkPr4EBK5FDvLKU6ltRBHkDq2H6b
         nn4bpXZXNIapeQ/wVdIIzsdHhdcWAENrdkvJkX+w72uEoN8OD+TPzrf7KtGP+fZZxtas
         IuCS45MEmrNolQ/foYQrx+pbaD7BaU+tpssTVoLjO2duFw+97lJ0aNj3YaLZw3F2JLsY
         /UadWsGXERq07xuRH/u3ezNrDGvwDXdzVgb8tPcmDJxdbacAoB48tCp9IQrbKGVT2trV
         2IBw==
X-Forwarded-Encrypted: i=1; AL+hErEOsKZ7WSRCj1SSrXjAXMnTKv5UrN7LBHty0YxMxJqqx5tne8UVKvJIoCX8/xoJhUYYamtPUD6P3cVN@vger.kernel.org
X-Gm-Message-State: AB4q+uF4d4UNdmJypVHmVNPyZ9834ue0HiHQ3Mbp9lffORnAEe2od5Wd
	f3JY3mTrNiUPCzIwGylDY3h+NtKtOBboGZgzdbETpcQW3tJWYgpeZmOIASg93zhGNSzCkTbdBeg
	4jWvGkBU2OiNFI3QKGoOrVNzOglGHtyksSJ1Xj3Fiski63kHjFUynsAtJhpxJ5c8XoB6u2+PL
X-Gm-Gg: AZFdTZf/ahpWlLFDFT6nYZ9zCX2jvq2NVi6QMAJ/2+I1bEhFs8N5+77I5ATcTjrwBOu
	jy5rumd5ouNFTpo56It9cubKQvJKY9YcZhg/rBYKNcXv5eA0boQo0JR7vRyA1IcmnFpWwftZlKk
	euZ4vOAmGrIfhrZr8+nsFYwM15WA3fOFStgSUO91Nez09AY7GOAuxiJS3YuZxOrOBSSq6+/I7mA
	ATYzymAIF1Vy1rXKri8GNXT1z0mjEPBlGjh4UuqHaxDzqwKz9BkPu8P7YYc1yi9zhqiAYaiv2wv
	F1yPJtc/Zp8uH8t9GxIbbzbceook8lRlL/PFSJTiny007H+7lgLEKlTsqp7/MGVQeby6lWB0yoy
	UpJIMzb6vHfZfgREUXyV942e//D0cSk8VNTWTBVK5H5SXmTJDG0wuFa8AXDirvtyIeMuBWnPqE5
	FR1HjkY6c+INPYZ3tH86VI/Lq1zNjTJDUnv1TyCH8L29L2
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639207b3.45.1797642976233;
        Fri, 18 Dec 2026 17:16:16 -0800 (PST)
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639057b3.45.1797642975675;
        Fri, 18 Dec 2026 17:16:15 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5cafasm2581447b3.13.2026.12.18.17.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:16:14 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP
Date: Fri, 18 Dec 2026 20:16:11 -0500
Message-ID: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com> <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: hjzOPwOE1vtdGsPqb2zwkEUoN1lCjKld
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX9EWBURmj/2bc
 DT1FQ+3YSZ+uTgyKPtQ86W05OiEddsGsAuMDyPpBC7tJjvW91cofwIGBaPXf1KAYWwNIYLajobI
 gdP8DAXWchjvqO+KK9W9mjytN8dvcnPZY/Au3KfYVER5oESZUBg4wnD6i4YxpkprrgbdUI2eW8O
 PJ3WFsq/N2vau/rgF7MKsdBulLasHQrGHudQ0GtZ8p3cdhZSe7jmkG59HvVa9bhkLsH1RPGeeby
 76P4WZODYyRCjU/DlFxNXTXRkkO3XpYnrs7aV/gquO2KiJDvZY1OhSfVnFtlYI9OYA2Zk1IlqOp
 idvAzXohXyjGuymhC0JYzWeqUDW83K+7cJStcvUBsqCfVSwtuYx/P4IRW+0oIbxwtXHq4KBrCK6
 yaz9wprGKT3q4BE4qMPeU/A1NLlbPxBfRMY7YMFyC8eEY62p4rhlloUBTETY1WvGtyX6kOXcLlT
 W9c7XVoAO8D6ofThzSg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25dae1 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=PvqVm28KONnbIEspb78A:9 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: hjzOPwOE1vtdGsPqb2zwkEUoN1lCjKld
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfXzjfXZ/k37Wz/
 aKgZAwtxfYo5HUtOVKhJwOZC9qVhGqLZ85cYwgn+Tz2R8jlE6sEjS+q5vwLdjws1B5F6HlDiaiN
 KQZH2eiAfJJC7p9/3JhpucZTrUw3rVM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and

The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
It sits on QUP i2c9 (gpio4/gpio5).

> +&cci0_i2c1 {
> +	camera@10 {

This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
pinctrl-hawi does not describe yet:

https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com

With both, the sensor probes and streams RAW10 4096x3072 on
next-20261218.

> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;

Outside streaming, runtime resume of the sensor fails with MCLK2
stuck off. The MCLK branches need TITAN_TOP powered, but the
cambistmclkcc node only votes for MMCX and MX. Should it also take
the camcc TITAN_TOP GDSC as a power domain?
