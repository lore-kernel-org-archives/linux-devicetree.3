Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325179;
	b=N5/r9lzf0/G1vNojunU7tT5HARKr4xpEx9ZmOu0L/lRhIcwJv0tHRu5tMlVoMKQLhlPi
	 Y/J0wWAp+EJE5/2ae/m5XDCSxb2P1hFPtTuWXGGUnAKg0rUPhGWGVN3YSpY1V3bWzo7zm
	 6ALWlPIJW57AsnOMdSnI/5ngD1pcMDcCPU11NK+715YfUWVKugp+4JS4G9IAmSn623R0j
	 bZcywKS39koDSfSVhazrjkQRuIkYn/r6GHWq2E6B46Q7iCdL1mUxF3+jR678g8emAduFn
	 h1y7ZdJET0jOecXZhySQXeIq0dpvObOXAHaxs1w/v9WO7/4q+pL34gu4+xYcZ5VsJXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
	b=aZz4tIwsJgPT5xO15PwgHn4U6blbXTFDyrFlLzltPRqh0x3sCu46jauhx2a3jDvCPRC1
	 aZpoMpihvZPHaAKLWv2iMKdo6b8qcLJBlEWHrQcd1lcbIc2u05fckdN+760JPocv85AsK
	 JEZz+WmFIqvIYxLK0QZ3TOJjm/v9K9nVYTcjEj7pzRxGpd2HM+OjM8JKaqkg37Bs71SM4
	 37IjteUE2HHoHO+7JsFF2bufN3M5QAKn9YdP0shNsIDSxeyCrkSUAtWJQsxE72M9EYzNA
	 aHHqtzUJCkEX54+Er9L6VudGmoAINwiN8+8InO8FQHwFT2zL1/lXdbx1PqTWPoKG7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llrz1Ktt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkHXbwVe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BC3606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BC3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llrz1Ktt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkHXbwVe
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDCC2932265
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=; b=Llrz1KttXt4vXgOX
	fXHM3B+IPgjMjTk3ukjaXw9ATwHoioSJFRgdVdupCLCc8u5FxyhAGxzESndh31bO
	10kv9GdnHkOG/BsjoK0ZkHDQ7xDqBTr12Sgmq9NIMR7Y+hG9UhwzYiAgVrx0Cpd9
	vFcbRbS7P+NUrsdWFXxBpCqE1oyIjIOhBdElRbjqxZxdnpC091CFqkd6qJIUQZql
	HKBX8HALTv957VfVksDnACojzKh44RFrg+rTX4UD+s3emn+ei1tDBylkoY7ZxKUV
	LqtVgUxobiMn1Eu+TAVoLAWW+q2S4JG5awPOHUcY/B4ykf2PRnx8u5+Spyg2syiN
	DMvw5w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd517s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:59:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7401e7a7so15947385a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325177; x=1797929977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
        b=FkHXbwVedDLuSzNne0OlFQ26YgVrvR8eSksWQ85EsRG/WzyN8KTFpNF7WO4pwetp+Z
         Iz9/MoDP7yJE/5rGYaRZNhYMO3y2TrVACSJSJGNLaO3D/BB0TRzaWLSBpaFh+Bfyu8yQ
         5JxAvdlxGExuiesm85xc4ug22474cM9jDLUVkdZX34K5Gtba6CdfSMbtyuX2JaKKwudb
         fU4Iq4gF5V+PAekH/OHLd/4ZM+jE2jYoB5Gfu+4A0FZomGcl2oyMRE0y+bDo59SSleul
         f4ugvnf8F/RQ/MfQcSiToww+utLniDoY586HEepFyv4JeANg5uhxdFCMo4efhqmBsSOA
         s2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325177; x=1797929977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
        b=RrPQPNFyu3Y0f57o0dQHmk2SOGoX32k5ApC4+36ptcBYMQZcfH+BCO7KW8B+22ATv1
         CrFkcGbz/JkUujkNp3n/xjItaQiG0PaksoiwBgRitCtAfNEeMgJFFTfLESHVHB/AYLIK
         1Jf1lMTyZfti9fnIkknHAnLnCoH2jHj1vR0ZDPcqIMh3XBTk7PLmAZFD99bl2RyZbMdb
         60dazL5T+ZNVC7mv2+v4uAybhfoz7yV7pRmhz4Xu+YVWEfRju87JPJoxR7/25v6Dv+vj
         SENC6su290dxgpDW/f0L2lqHXd+lr+AW8hkSh2KF/b3CX7a4DSUW5VzpkXco1wniC4o+
         Sd1w==
X-Forwarded-Encrypted: i=1; AL+hErGAageeDsZgBBPxMBSVP/tPpb/HK3kkBAMdnWbW1Da4eXf2TRiz9+engTE86BEbV85Rtzeffxj3qKGH@vger.kernel.org
X-Gm-Message-State: APuU4Z/5ZGuVWzqbuewXq4dqoqtNhTLw8NCmiXdMxdGZ75uZE+nJtrrC
	JgzQW2Lp6nS6LnSOfx+CBMfFXnQUmVPVnWGXChtDS2qWNlVKUSgX8CMH8yPeCRs2+8IfU+yBf6W
	DPQbmYq4guBG7qmnJ+GwuPu9JG73Je8MU/xZfP8It9EUm+j7DcTWpvODR2IJkgfaJ
X-Gm-Gg: AZFdTZcBOBGl5+VFlwxJpFc0hmHRPNwe8lmLG5tNqLTNDgJDSDOE0j3eMKDysGdL70L
	5yJrnCcUnSlWGwewtn1AaQcpopraCdrgFC2rf9F8LghMfrRtKStIKr7KjSGUbddJCku0JXc10RL
	dnPyC8d8kSpT8O1p4Ll2c2toA1p0hVGGW9HH9R3S5SnSFRB3gOqnDh6W5Gbl0rxnX/O6FrR7Dbm
	4TgjFFOSlsACeTueQM4Fwdotie2c5/h4Cns66Rdh1/9EP3inqpuPWuWwW5yoBnPBWXyPFdFpI4t
	JW3yyC2UeX5JDirftVjKXolqdXR6zRgo7nDj++aNE++Vw54qhtI2Tvmj5xHg8Tmy1KDGbpfsdZW
	SzZSKCB4rWIE33XcqSwPaQD4AnI+emMw9qEkp1KdnKcE4D+jYgWG5S+dJJmjE4/kPWXshs98=
X-Received: by 2002:a05:620a:2409:10b0:94c:9538:2f0d with SMTP id af79cd13be357-94caeaa8a06mr233637285a.4.1797325176544;
        Tue, 15 Dec 2026 00:59:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:10b0:94c:9538:2f0d with SMTP id af79cd13be357-94caeaa8a06mr233633385a.4.1797325175997;
        Tue, 15 Dec 2026 00:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm472425a12.1.2026.12.15.00.59.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:59:35 -0800 (PST)
Message-ID: <91dc667c-7f88-475b-aea9-82256311d2b5@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:59:31 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add the Acer Aspire 14 AI and 16 AI
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
 <20261201-qcom-acer-aspire-ai-v1-3-384ff2fe30fe@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-acer-aspire-ai-v1-3-384ff2fe30fe@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210179 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=RR8U6G67c1H7aqAcRr0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX0MNJo2kfrUOp
 I5E5w5JPBYvuwdLopOAEbiY1lV9ieZQo2x8ZmPODn/n1nVVU+tEqEeDg6z5V6MgGHTMqWFT6QJ7
 62cYAIP+8gKV4pN+ZcuS/jpwA63LNH4Rbaqw8OaNI117SXQ1zWJ6A46BJOlFsI5BYP7e+gW5Ftv
 qOJlS07/I1l18QR6ndoLIeNcaQsAgJLnQ2vMGJdKqBzo/ND1uX83A7oRRrijVZ9JOC0E4A86Jwn
 cm76ncPWnMyFpPolfunLPZDu1JS9azvzZ3ogiUTDnmSvusW3UfHgA4VSXGE41eGiiXxJbPmf8vP
 MNpzuzOzhT4DXYkdj+W2dTE98D9hArFiWFD25S6Lndld3hvrB+Q1G7J3F6osCMYe1gfNamJ/vtb
 fjmShQ+D/DZwkPGjiA6WIiU6n/IbwdnKZ+Ce2N/YEemAd6Ur5/+c3bjzLJJSui6UrhA73I1gsjn
 pJsgHdh0RQg4Dec8eUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX6NAeNi2R/zUT
 b+yyOvAlTuEhtn+yEhc5zkIRak2dhVdnczf7O3mEsKpDpqMnT5z491eKZZbce4TZXayOXSxN6Jq
 E7jL9R5TB1Npau8d6gZIUTdLuqzmSUM=
X-Proofpoint-ORIG-GUID: 5Cj-OUQD7txSr2g4UPjM7PmyCZZkK1ei
X-Proofpoint-GUID: 5Cj-OUQD7txSr2g4UPjM7PmyCZZkK1ei
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> Add device trees for the Acer Aspire 14 AI (A14-11M) and Aspire 16 AI
> (A16-11M), built on the Snapdragon X X1-26-100 (Purwa). The two
> laptops' ACPI tables list the same I2C, GPIO and interrupt resources,
> so they share x1p42100-acer-aspire-ai.dtsi while each board .dts sets
> its model, compatible, firmware paths and board-verified nodes.

[...]


> +++ b/arch/arm64/boot/dts/qcom/x1p42100-acer-aspire-14-ai.dts
> @@ -0,0 +1,31 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Acer Aspire 14 AI (A14-11M).
> + */

This comment brings no additional value given the model field
right below it is identical

[...]


> +&tlmm {
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop this line - the driver asserts it fro you

[...]

> +	wcn7850-pmu {
> +		compatible = "qcom,wcn7850-pmu";

If the card is removable, you may want to use the appropriate m.2
slot binding instead

[...]


> +&i2c5 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +
> +	/* USB-A, usb_mp port 0 */

The label makes this comment not useful

[...]

> +	/* USB-C port 1 */

Likewise, the OF graph below tells us the story

> +	typec-mux@8 {
> +		compatible = "parade,ps8830";
> +		reg = <0x08>;

[...]


> +/*
> + * Only the touch models (A14-11MT, A16-11MT) have a touchscreen: ACPI shows
> + * it when a touch panel flag is set, and neither report's laptop has one.
> + */

This comment can also go

[...]

> +&tlmm {
> +	/*
> +	 * The ACPI tables don't list the pins TrustZone keeps. This is every
> +	 * range the Zenbook A14, OmniBook X 14 and Swift 14 AI trees reserve;
> +	 * none of them is used by this board's nodes.
> +	 */

???

Please minimize the range through smoke testing and try to infer
what these pins connect to. If you don't know, don't guess


> +	gpio-reserved-ranges = <34 2>,  /* Unused */
> +			       <44 4>,  /* SPI11, TZ protected */
> +			       <65 1>,  /* EC reset */
> +			       <72 2>,  /* Secure EC I2C connection (?) */
> +			       <90 1>,  /* Unknown, TZ protected */
> +			       <238 1>; /* UFS reset */
> +
> +	acer_hid_default: acer-hid-default-state {
> +		pins = "gpio91";
> +		function = "gpio";
> +		bias-pull-up;
> +	};

Please keep the pin nodes sorted by the pin index

[...]


> +	usb_2_repeater_reset_n: usb-2-repeater-reset-n-state {
> +		pins = "gpio7";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;
> +	};

And drop output-foo from all TLMM pins please

Konrad
