Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300873;
	b=I19k+KLqVyZLFPTDok7sL0sYeoOVKMHVzxUL9XrAGOrxte0rQN7bDkqHrvo6SWDMkOL9
	 kccRjRjQepvmtcs5oSTCz8lmad5IZ4LrG5luzi4zqarzW3zVwj+Q2ddnmIrdNYBc5KfIS
	 ffg9gEjiovTJxWCpf0R7oY7820ON7aJE2OdPX3qfnSzD1OsX5vOFT9l6Oa8vmqFET/WFa
	 siDyMngLxaYhEzyR2xEs53t4qR0KSU6XCRMkGJArqHHuvAuwGgvKpd8LSf3eAF1AgYrUT
	 tHT4pNO61jnsWrLIWyX3SCgW4Zuhk3+DoosOfUCC1M1AQO+o34Av/5eGV7aE1qrVvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
	b=q1IjUkOd0Hv4x0gIGfaHcXwWEbDFueLgpCNNeCIC+TVhgqAL7XW2gl0cMZ3iGFIHTdBZ
	 N7H0OfyB/Me8aksLSzqlpbPezSSPc+6Gdy18uMx5iaxL8qbT8IZOcmgwOW0XTGjymP1S8
	 iE2w9/hTmprQGIO5d1hq7dXgY7Zwcg3qYRGPQAoCuBYgH4CjdTHeR6nY7bLrxq9ZVJFl6
	 T00tZui02StFxAJpB4clT4IRNOOBnPPpFPW8rIGvGZSsP73BhAGkj7rmOZH2TxrBZ2eu7
	 qEUs6KsJimb95lX2+Dm5Hgc0oNRsBliz8qwtSc49+BParBNt0LUGqha1fLMo3yujkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/MtCr0l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900FB606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/MtCr0l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BBB2l1809618
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:27:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=; b=T/MtCr0lDWZvhP/P
	ELwaAquomcfeWRqaXdebPubhqKS8gN/zB1SFj8zyAjxrlWSCqnO/vHi4ml5oy9Na
	pQjMjDNssdcDQMg348+FLfAgRIW7UUGIKnkF9HkdfDPOa0NPLhogf4DpZkOr+Trb
	6AEVSARAOyMmMbmiwFSE+A9cUSrLk8NStdBR3nLc/8DwZe2c6ZqaC0liBXRjPCXI
	tAjpdaZtdA920fW49YDDopaYAGPeDp0Np/lPz/y0tYrG+5u4E4s3kzROwdZmjeHG
	QIYeqQq5ZU7fv8TpZGTjOn1H41+LGYMxmET8Wq2UHe7yIwyo5LdVtXCq7l22dJLe
	69VEaw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durje7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:27:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so21682081cf.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300871; x=1796905671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=RP6Lpt8D+2Z7450hF27YHO2AenBjQ1dXM1mJ1nNHVEtMHePPk7/UAUbpR3cmCH9TZH
         PHYuGtdKPy6OSULsmio9YMbHWP5ezFKsETg3HEo6AmrLf7rl6lih+xnbCvtEzoZpe5Do
         Tyt+hLcW3H+7aqDLOL+BVZ7Md7ww8HuKD2nw/xMVl5mM4odskSjR+hyiX2ieB5wFFINw
         3hl4hrckEbuxokdP3yH11y70+qvMWdE8FVDz+GyHbWHNuN2GCRdLqWKCgXi3RVnxxxwf
         0bBng+a+NVxAAaHxZUuHzt/0negSxakq1fJpdGBrEwu1SMLLUt/TdPDHyOnVtwvcwISp
         LUvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300871; x=1796905671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=Q8ii9+Pt8D3WOREZg9BjVXpxK6XDpYVlwx85/KE0DwvZ9CAlMzQxhqKY74BeDVn0ve
         0IAB0z7dMGIEwKbIjg2FFQxKFkVR2+rVr0ExrsfQe93aF2HmRahIob/LwUZRVdPsi+E1
         SmDmnM9epbWidl0VpuPPP+d/bPVexAaqJewHJR0jvG6fhcXDLhpWIj7nMAGSrttZuxAS
         Mn1h2FZWmtstcO8ethgGrQST3v1h4gkWEdLaX0V8o77y3tzINTSbQ9oXJwCSiN35tj8v
         FifLF87D7X6DoLwCK5AMyMkftXkBLcyMF7GfPap20Lp7KavwdI0Yr9QeWJrt9HgGZlnH
         mO+Q==
X-Forwarded-Encrypted: i=1; AL+hErHaddnHniZI4Xe1T0UbkIbY32cWQbV4v/iLWI3NwWoV7I7pRQn4qR+r6ve/FIe/S6Ly/Lui9qTFS7sR@vger.kernel.org
X-Gm-Message-State: APuU4Z/7+fb/JvTcMlK+IpgG7jqiFDusoGzWK+t01GOqWvaHMZleYVlI
	e6oetqBa5Tag7WqHRJwfcXBk5wxXtb4qTSuiCQUpmKrD3QrCoeCRDULDDY0VWa9YD+xPKjUu6YD
	yudHg4lczeK/7DrIHcHjS8hR6Ad4d8AWUtPARg6lUBatOIVRCrTTm9ugs8mgMCF7i
X-Gm-Gg: AZFdTZdM3ukcrHKYrmTOFnztybGEXyuExLM/E+qO3++qDHPryLJrSMVlOts9Jpjg4K9
	1NfmcUwhnWJuSjbM4hfhNsClQDfwWeQU0pfXPmZVNtvpnl2JbKnFLLyf77LdXfBHNrc8E813RLg
	LKc8GDbOl1RjJ6xQNBmMmG6Qmk5lHZ9GLxtpk0Z7LdfqikhlqajGN8MP/pN9gSQ91CCiptLRujv
	/G/Dx5U8ggwh4h6l4kfMqgQ0PWSK43NABMa3OMxeqBy/zsSPpo5wP50I0+eNZKLuJiAivFO3iF9
	Fmc1oqAXuWlptrAfC2EHjyrsoBEByHkG/mfL+VsEA8fBTxh3WrV6aJy5urg5eUETrKQdkbrDMxi
	PC7E7YBeY9B5VYvoyRc/qaI9RAL5ZWg0JVw23SASrwPn4ahUWRZFzSTtRgq/6eC93xLgYWw==
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662921cf.0.1796300870833;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662541cf.0.1796300870413;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1481742366b.69.2026.12.03.04.27.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:27:49 -0800 (PST)
Message-ID: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:27:46 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: DgvL48bwCM762TYxJataZavU21beMXrK
X-Proofpoint-ORIG-GUID: DgvL48bwCM762TYxJataZavU21beMXrK
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b116047 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VZd8OULZ2DkZCbrbEmwA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxO1qZ7lIUlPB
 iObTLK2fg8y/kRmUEgV4wvI75Ds+JcutdomXdV7ial/IgykdTmDliRKR0+IluzsPbbAmv7sZgYb
 57k+RaIKkTB3JO9azVJw6w8de37oMnTxYw5/s9CS0yMzuNhteOgs2kiFaAPZ3/UR/A/WgEbkVHf
 q/fr8p1ENf8eYxCZBCy6youIPuz6+9Czid2U2TDG3nC7nNCn+8889R2t+o5UswegFu3F5HMGoF1
 O1mqxf9L+vLeeP3yTo+CEXIxjLmzBl59bV53091/1agUXhTrldwZLz2JPOv71d8d/dysgZFFDfw
 ha7+FANzyFV4SuwV5mLTJ5D0pzhrY6X60PpOEBfpmvvO9ldc6Fb3cVHOF58vK39fzkwbmKqYuMS
 7f0gOqf9Mn/UI+oMUGZeM0jXuXDK1gGuVEpqTQtJFZDmaNoaT9Qa+p8vfhprvmCPbswQ76ujuwo
 WZwFZvDEDUBnCtRU6aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5Hxey74d0VUA
 e93QkeoZIgl/lUl2BlJOazY4zZFptJps9EkFesalfdwWXzkkKfy68nr9J+CsMruZ2YXQf8I4/dO
 5xtP9slPs9PZhIpUskDpmk5Ex5sotvc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
> carrier board. Add its device tree, describing the board-specific
> peripherals layered on top of the SoM:

[...]

> +	sound {
> +		compatible = "qcom,qcs8300-draco-sndcard";
> +		model = "MONACO_DRACO_EVK";
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
> +			    <&mi2s2_sck>, <&mi2s2_ws>;

property-n
property-names

in this order, file-wide, please

[...]

> +	expander3: gpio@23 {
> +		compatible = "kinetic,kts1622", "ti,tcal6416";
> +		reg = <0x23>;
> +		#gpio-cells = <2>;
> +		gpio-controller;
> +
> +		keye-pwr-en1-hog {
> +			gpio-hog;
> +			gpios = <9 GPIO_ACTIVE_HIGH>;
> +			output-high;
> +			line-name = "keye_pwr_en1";
> +		};

What is happening here?? Why do we need the hogs?

[...]

> +&soc {
> +	lpass_va_macro: codec@33F0000 {
> +		compatible = "qcom,sc7280-lpass-va-macro";
> +		reg = <0 0x33F0000 0 0x1000>;

I am not reviewing this further.

Konrad
