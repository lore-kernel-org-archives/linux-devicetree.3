Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109550;
	b=CTAA40DQ9lpElciWZaE/jC0STcIlwkNux1ojHWt8KP55rUmcCrWDUtY6NBrFiRRXu4ZO
	 oCj/zIzLzH/XtbbpksdfXZtvRPZUbPwaAVb33HrzqIAu9HS1jFHjTmFjtveA/IgrVxmg3
	 4TH8wFhZ+XXXepuMcTqPmBpoqsPNv18XmGcFlupuiNUSectrwC4qf4+8V/TN2D6QYTFE2
	 4t89HPaaAqYqVJYapFzeKxyI8cxyOIBU1ySC/grwwTCnVk19S6XtI5ZGCUZwd38zG/3Qf
	 F7yVAiXb4uAwe3lNn2ZbszYclBrf+MZrA1j3UwEXkRqZa8KhWtRcow295rlzIrvpziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
	b=2UfXTkfMIGWIZhD06VDesj090xTTaA/bn/G1HWk24PCVCVOrIThBOW5t3sHzvX83yS9C
	 dwotFfQPdZD87x74eht0woDILjSRDGtkvGqBEcm1O73vZW0F02thIbQDSnf5EGOf1qghx
	 M8HT+bnutRA7NvS2GEFNoZBaJs47pIfBxfT4n0Wnbd090Dk45DOW0BHUxg/S2a4FSFxEx
	 Slz2+uOZo8CR00tefBhM+zMA7v90HQNPGAoElY6G78ze64SRMSb/C59n7OSCvOxuDzxll
	 D9hhgUdiS+u6NDoRcfQu6mrziSRGE+WRx0NpMrPrCsX1DJGvU6uXAYpDMjXZhTZOcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476DE606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaUmY3860086
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 21:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+zb77MAHYJyRYScTyLKNZi0
	4hkUIeEQDquFub4q4z0=; b=NU02XRkDo4sriyAVP/m3FCWTSN5Z9sMcXzzto60x
	pR3tT9jzgS7G7zJztqwqdqGAyTkIIoZXCXImy7rdaatDJ+W8Yc93V8v0O7PQarV5
	yyICnHuuw+8RxVvPlF+JNbuua6Zge6lmdm/mI2HblYkMXcsb0SxEeqtIr7wDp3sf
	tA6j0e9bVd6JDCvTxlPI7NLBfCiHJ6vZ7XVJpGAp7OjPdjJknZjpWrvg6Uw3is12
	VjRM1grIfF/76305ycCNKoIOyWbLAumy/ZsITDKNQNoBuATYDNZD5uEbVVCW3yqp
	uB598sPcY5xhcCozeaOyA1sqa5gwPqmyUl5Xnuhq8idQmQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9eaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 21:05:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ad74fdeso38325076d6.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 13:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797109547; x=1797714347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=S4A2jjjXsbn+Da7lm3+l8whf8MCxBd1Ffg2xz3BBEQvhMdFCHej3jldG5NoBEE1WFE
         vtA6XVi2CGbQKvtDJ6NE0PfXOmH2mknc0x3y6rWTS8HScpoFAy5axJlFY5olSath7Urf
         YsuBEHYKGHa7SOr6qgSWcUJsRkS9dkKnxaU7NpdLVRz/qmn4j/iWnhqAwKnGlQJLaYl7
         VuU1i5Wj1aTeMjp2zvHoNEg+bArykhqUqEHKP76iblrS4hUOTQooOfnG3RV9bRit2dpV
         TkDpRHQJ1uJCgLcrp/nh+Qwvpgea8Qf2PCp7BqO9/3IMMKzLBIWkKHhbHnbZC9gfwaWE
         6XeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109547; x=1797714347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=Nzz1CDXZDAuHUDPBvEACjZLJVhh3YqseOY6rVhzee6l5E0omsds/lnXZh0sgD2H5cj
         fKVe8zxg9m9Qcq3VDfL2/dArfqMerPbJlFE3kCEmGvMSmKEbc+JdPE/Xy3WLjq/Dap54
         x6pxOEumyHjrF9gllg4peFkkphH6yaZ5KgbuuUcw3WQz63Q1cnNugHTlEJ64MOri4DIZ
         mH/ymsY0x4AjzWhNG2wkR2IahdZqhnvIJ+2OZRkHM5O86R4CA/rcHSPEeowxmqjMfxK9
         qsBpyieOeS7XmutrVDfmTD7ODvjKw5fdrN58XwfygCNU8xmWcDZbWthG9nac49Y2gHTt
         mVHA==
X-Forwarded-Encrypted: i=1; AL+hErFRWo24iVTz+7QciVJ2j8ch9R0oAY9m2+qhnwo2Nhns1xexihaWqbnFetxsnjL8TwFpqNEWRTANH+he@vger.kernel.org
X-Gm-Message-State: APuU4Z9smDuDdYzTEBFHX+WLZ3O87UmhYvhVH2UulLSS24ZC73pPBoO4
	UxOhwjUv0paz47UVLZvSXWb+wrfDmH0qtC2RQzfU4RTTpZK4e0/w5EHwJQepi1pA8KWt/5pUEp3
	lORcaq1QoXWjXrQ4xGN9SokBKwqoTgySt5+FJJbBm/pgma4nBFcgMN2NYiMC06AsBvqX2lhji
X-Gm-Gg: AZFdTZfkv/VjyC4/hNuKnnB+eXi9TisOghBhW/5fanQ7uZbYG65tW3UOlzmGUGFs95i
	p+3Id24vdYJzILNAsM6Z15B8KpYzsU4Dp+G7n9mgHwgjSQ4pYKxL3fySRsESp5uEVHRnDUSQOyU
	G3wrlW6Ne094I4VncL2NHcdXL2tuFgU+x1sPwVcfrW3n57mFU/q4HLMbCuhZg6W5mF1LLxTr4Z1
	PKEygxP050TE7HJl/6IWY4XhOoTaixnbmNBfx2wY7AJU59O1825/T7KuU/KHFM3LVLUlxzugzpm
	dDxwAHhMrbaMuGqpPdOb5iPXcw1p6nOJuCZdjJ4Uw6DFq0TUAhZ311tK2tnyZABQoM2z18L5MdX
	GEDTL9Ka2hQ/PXNNFK+kYJT1TEivhSCnH6xysH34HPBgXvI8b9qZXae0VHdL/mhNgA2JqJC4Q
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668721cf.73.1797109547309;
        Sat, 12 Dec 2026 13:05:47 -0800 (PST)
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668371cf.73.1797109546768;
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fc9sm608414f8f.52.2026.12.12.13.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Date: Sat, 12 Dec 2026 23:05:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: marco.mattiolo@runbox.com
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
Message-ID: <kgzf3eay6iaafhc3r6uddslfupo7tsqqhjrbvgb6gimrg7h2f2@r6pfpqtyqzkn>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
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
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfX6oMaFQzCStbS
 /KaMR3lBQQMOGMmwgYMmZoE0j/7GHSY0ZAXYDIrchdvX4/Kdmw5DqeggBeyDThP+5CF/T1Mcyx3
 xhVsA1aFA1aYjAwfo6fv/Bxu4HVU/fpDK2W/XZWfe4UYx68j/7mVEJuQRT535ypDH0FPVCeJXNI
 tp/v3IWq6qcf7u7njU25tyw2zpRrLMLSM96p9ibWnFcuczGjTCgJWVIqivYTagjvcz8wPNBAvgf
 Q5EYqWYl6sbwrj7hBFxAtyU47oVqAdfPUnlxlZG5IsMqLwO8rveNeJI5uOnYC8IWCIJ9irrk/uO
 ag0du6V+M+tlfM15nMzfgFUNIA0Ijw7MLohw7pHzBxxYWdQ+fufBCZi7unicdIcw29PDUvsHnlf
 WeZXqltUwkWfNCs85HbG342zejw/aqc6RGOE3r0uMtSWDKVifrcPq9+xn/F/1WgVGHnO/OhaXAB
 5TRwbnkyvugEQPbM0nQ==
X-Proofpoint-ORIG-GUID: Z97zuvSBXG22nyET7qBTvy8aCFXT08Fi
X-Proofpoint-GUID: Z97zuvSBXG22nyET7qBTvy8aCFXT08Fi
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1db72c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfX7CohhdWcpeCJ
 9QMl3xxhT1h1gFllUdUXsesxlcui7dhA/b2Bo79k6G5OOe7mQr/DHQmkUvyjgLt3dOSxJQ4nhva
 O0Trp1OYeL3u6ImLGPVcZ5W/ztLAZCQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120084

On 26-12-12 19:23:21, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
