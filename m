Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985813;
	b=235ByQvRmrpYdCRlxq9nDXvTn3M6QBFin6MUGG66/Ww6k3uCHItpsfYkBstWhQaWcTbK
	 G13ORn+ZP9QA+7DCQY47xi02Eoojo/VHdtBVtFcTJKyL+tJ1EyGYAZE3vfnVazCXl8KQq
	 Sk7IL3YGCJOqJu/uKuaThUE3UZUrMPfErzKJmaERdfQ8eCfy4NOJoJ5Oc6yvb0uwX1B7g
	 K9JmHp6JtZfID2JMDZ7LcX72V0YBCXQNY0zQjJXKlKhoMf41irQL0iYGAyrGVPU5rnTJc
	 AL6hUT8r9IjH6n13e5fEy2Bg0HHGncVkH/sNQIqiyT9S3gYWN1onoCJIqPrE/nGKPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
	b=VQVpBkLrLLat/kGiwXAw/cYSoWNBK9WlQl707OedMYMWiqYHNeRfo1j1XTixbqZQp4iS
	 YaADkvQUCMuj79Y0oIVVWl4n22UrcH8/xd8nbZbQVfaRCDOhgn5NAeYVr/8PReFYkl2E9
	 ZthT1bWpSNetjkrWTpWKPHiflgTLGe8Vk7MGgMRYkwDopk9aSQJfmBIo6O4Pkvri9kHY8
	 fl9CWm3WGNnZeCLP1dYw26wu8IkS6dCp/sfh14BCSOBUHzRkZxdkJ1vJX43Z6V8KNgLBW
	 UpAOLWWxpf6InMNLMWmX+oVPfHOlv0px50xW5FhYVGeT+kXXCFQz/pdmDpQwg0SR80A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GBVHcV3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djRU07d9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FED6606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FED6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GBVHcV3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djRU07d9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqUL904771
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=; b=GBVHcV3vmXSfuAgy
	QR9d2+i7YV39FdepCBpyl1IapMa2N/R3TR31URCvAEW7pKf9jKXbOKrwia4n6F2Q
	P5TJMV0mi/5/yDePvQ88pcUOtC7+Qr0wokGuIIRYDrNFvt+5Mcc2Y4e8fpoasYmR
	FO22Q3+slAyCVCqTB7//r7TqgTbE53ZEL89cPSc/aQ74IKolgox7+XHIAlgxO4qF
	66xCr0LrJBINxMc65iJIcJto2gNch/53uv4ZK3EnappQiVci2nMBJbWPpJWlAEt1
	kla05j9zlv4AVZLEFF0Xw+u94Vld5+X3N3eIxmOPBkVXJpODan+C8GmnyAyT1iL+
	MwijRA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa2fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so2990071cf.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985811; x=1797590611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
        b=djRU07d9PX1t0CQOdDpn/LLqi1NI6e3UCsfIZVFQXl1KEP5wozrXh8Z7IdXVfgZMva
         LYQy0BJqCKZ8OT4Pk9plqzAxgJBu5D3OtpIrBvVbVJ7CglRpYQ576GJRL9uB8vz1FvjF
         qUcb550W/KZTP9KDMOCtKqjQyUDWgQg8yR6DRtRKEk3prDEmE5215KNK28vlqy3SBxXn
         vYJIZaL1ONBFSrbjzMIo4kCsacbecSDioO40dWFqUFhbt9yrWtoci8GOJzC3qgnU7uYf
         Hp+5iSSzVPj9S9wegpAr5B8eCRH4+E4VAIfqOEEAqvf7dBMeZjHnBR36iXGSFtVauaTs
         6FcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985811; x=1797590611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3wxyGKZ32OTOMDxbsJg/AOVi+mgJMmzO58aMSU67sY=;
        b=sNJwbPOdrEkLQ3qbPxP/vlBts8pa5h9hdDpQNsO3zPp9GWVvJBuFjLLX8rtWd9a5Uk
         m+LHyCNh/S2D6xR/vHjeIsbWpy/QUAXis0i040mAy/qG9NHlAueiKIzBpMfT05hO6Sc8
         68iVaOPpib/bEL9mXCSQtmXAIBgaKgdkRvBZxSHVPBAngEER7Fi974IH0XkDU3bSbivS
         MEQhmlJnV7Mq2XPPVbi3qXcZqzQjPAa9i5QPpmDsQOmlw6QbyZ5e8cnb7ogaXpMjzUH0
         HP6ZgTLybW/4mK0PEFeo2Ges1w1EIp7fI7dxzSwRbqj95qRzwPqB8LtIB3F14qwCgifD
         4KSw==
X-Forwarded-Encrypted: i=1; AL+hErFdSgblMFZ9E4RPSOn4+/Kw0D1RvvBz3rLK9oUhEqeudkwW25sVVBlvVUm73iCgWWE+eTGZVA30vvkv@vger.kernel.org
X-Gm-Message-State: APuU4Z9ojKq46LBNv2XMymhsS+MmYEckCF93pXKXJWJqRDhs27vT+seD
	beMHuBTNJLplxpTRrUnuLC7pxRiPThzn/a8wgKp3lpT5E3Bf8Bwzx+c9ePlXb1B7YmQysoBWGo7
	tmF3gdSzY+HTSw8TeJP/UeABl1AqUvAJ7inzS8mw5qPc0lvyIKX7C5IJaUJyTVlpI
X-Gm-Gg: AZFdTZeM5TqnRreavo9H9CFTgXKYYECN1CdKKY0BJYJ9UVF/HYWzbriz+F2owpOTM7b
	sHJfShkGLk1H55K9bwYBFA3Z4vGLNHGtHXsdq09/Lcqs6erFge/axrjyh6L5XalcCBcN0Kdrseq
	fGnxxaccZa79Vs/d0S822WUkyQkfnJeMh42U1QhAhnjoHLyhmzUVMW16tASnVZhy61T3Uwyrk6g
	8wpUJFDD3aKUH1xQnemFVbGq0NzD2wqZoaBcm2473KWlFFc2i8HgZ8KdTAo4KBesYVNsrcqG7b/
	KBSgHHPPYkbMjoLyRCokdFrIGyKxYbhoiJv1vPZBoztZsg1a4VmA/tQjl7Sp1LUBq43tLSG3MAj
	8S7pOnk0+hO4beKTpE1LBMars8kV8FTKF9KSSLybkXb6/VEBUdsSDBAZIDDXjqiOElmtgjEc=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9242761cf.1.1796985811458;
        Fri, 11 Dec 2026 02:43:31 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9242461cf.1.1796985811034;
        Fri, 11 Dec 2026 02:43:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950644sm64957566b.17.2026.12.11.02.43.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:43:30 -0800 (PST)
Message-ID: <39f3ec5b-6dcf-41b9-8462-fc28e777ae8e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:43:28 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
 <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX2/A0cRccITXO
 /iu7B25v2zdY1GsBmPkH5lftkOzfKzBoUsuQZe69UK1Z46vFPB7QcjApcI5e+3LiXw3tEVTR7ta
 2r3u8IkgnBI70sdAAevDjDmbFKqH1eY=
X-Proofpoint-GUID: v-6EOl-esmrIRgrZoTEON_ZVzoqZT4GS
X-Proofpoint-ORIG-GUID: v-6EOl-esmrIRgrZoTEON_ZVzoqZT4GS
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd3d4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=A5ikR8fBS28KTWeZ3P4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXx6kv0VhY836o
 iNpXPAGgTxRhoymEVaXjYM+gYHfH4iU+5lnrRBmGdrnmVkLZ46mIlkrdgDzNEs3ttJT9fZDNGS4
 eomYbWdYe42tHLjO+1N0SuCOOT+L2DQOMnH1HBckXqYt7ACrGTjUej5r4bjLOnCvjZOiTjhCJ/O
 vPBBEMNBy3+3RU83ZK+GBa3MkwrZFaWwOZOzbWPfgfYF8n4JogbNu6AKY4w60jdnzQMuI+rGBNn
 GZEUIgVsk0d1xIqLH1l23yOH0Z9p0+Sz0Z5OW6KCMo/hYQqsmIygVYytGQ3TB1PomBphJ/BhNhX
 Ipxwvw1vIlGIxMYFVfO85S4vPIXBnxj+rKKpw9f0AL5A911ppL8kOK6xRXe5frXKGN3zyBkNwos
 x8nD0weV/HHoCle01S38eVNdJ3NfcGQv7IwW6eBdqb1oDeZcnWt2WZr6tJA+uKtYuwGn9YXmlb1
 eKOgIpfBK69c+Cls1hA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/10/26 3:53 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add a minimal devicetree for the Moto G5S (montana), based on
> MSM8937. Enable the PM8937 regulators, eMMC and microSD, the
> USB peripheral controller, WLAN (WCNSS), NFC, the touch screen,
> the proximity/light sensor and volume keys.

[...]


> +		framebuffer0: framebuffer@90001000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x90001000 0x0 (1080 * 1920 * 3)>;

Let's drop reg and use memory-region (you'll also need to remove
the @unit-address from the node)

[...]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible = "regulator-fixed";

Please make this match the other regulator node - rename to
`regulator-vph-pwr`

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <0 4>;

Do we know what they're for? Usually that's fingerprint scanner SPI
connection - if so, please add a comment (see e.g. glymur.dtsi for
inspiration)

> +
> +	gpio_keys_default: gpio-keys-default-state {
> +		pins = "gpio91";

Please sort the TLMM subnodes by pin index

[...]

> +&usb {
> +	dr_mode = "peripheral";
> +	extcon = <&usb_id>;

Does USB work without extcon? Can you try defining a
gpio-usb-b-connector in its place?

Konrad
