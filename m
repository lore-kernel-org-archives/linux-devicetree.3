Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132307;
	b=PQZaM1YCPRtpS1/b7/q9h9hPuZ1G1dCN7a6Ic3NCiZ2cKCwD1yDuNMmgM5O3FMxMguda
	 JZ4myQudrRr59nVd1wmg2VeuY5w8FQVfUVHsDlXVYLLy2d58pcGbfpELhX3741hvGeCg9
	 0SZFr7dP/JZyDYiF/wktIn7xgJWgGqonPPWWD6NFCpvf5mMrcMxvlbq6cB19RtFerBuPX
	 YeDl0WhCOKNpaVNcVpkiPd3uAyu6g9Bx2VRuGiIdt94mRx90ur30AFZpOlWvedAbcsYZ9
	 JZ5afXj7jMCGy+e6emGE4K2uKKX+mC3gkO+ktr4sh43vUJ5GoIOAqADtnJtEt2LmazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
	b=jnspQ5bFkzuxPMcEoVdXUF2TdMPnTPi2w1578CVr2u1sYOEQjZf/us2v/dlTwSTSoiHi
	 X9s/MqO6XFs5yB/+HuotB9q06uMUzz9SuTwI+t5eQmQiWABx3YwTZSHjo9Ef0KnC+eieF
	 aTIYamNcJv0QULJznmCYV7RTfilsA/vEkBt5HcaAuv5xxd86LzyvSAt6jSm90J6gG5A2n
	 qHczX8E2nzbwskiajJyV9z+9AkHimuXJbyYfjR0PKtcMJViaWXIVf/TIlrG7GDpGgGXkl
	 qgW6faPcCHpCRAyHBJhSsY5EZFSpspxuKWoa2ZYlhK6XT31KqmUgoqf3HpcE7xSVEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A389606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A389606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1Ods799865
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=; b=NHbjSHhh/P9xD4B6
	ym+c3vggpwO8PBewKOdRJ4UDs2LyCQKnjuGzLDbYtcfMxWM5gcJqDbINXUgJDVqg
	4eZS1r15pgJ+PTBsGhjJxMPmHJE3PRw42eWFblhGYIQPB4UsGbV/RJ8/sCLCD3WU
	nz0rsWLks+9hdi8JlOJqVqNcFbW1D+SuAuQjJeUjePt2KJZvZsz/AQg8FlMqxyD/
	XqKtTPMyKFtbto593FoAQ6LYoHkb2jgp6vv+UJ0iEac85NNvdkFrCgQsKrP3eBxp
	vsFEjqVprFAQ4FtThvDoCO5qE961869qf7RwiIrdb4XWdwEWSQrspn3PEckwejdo
	Vv2fRg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2241-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:38:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecdc7807f4so498226e0c.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132305; x=1796737105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=Y6NRY2rJJIoYc9vDlVFbzWXK3bDXSwVePB04vChfEcx0MCnfUsP+szYwREyB6ytNa4
         cQB5iG5uUTyIp4HsQWLliYyyPE3BRS/zQopDEBijtHdDxIL7DK7B1TdBLIFmr/UttUKG
         LUXwhzzRILKwIt2VjAwYarJxpRfAcXj+5ysrilWRfOBYW5BhHOT9EPr5gHG/navSjCsU
         ekkZ00HI5v9CrGNTcaGHdeH3UW86PoOgtJHNYpIUz2HfFm3WziVLIlRv8Ba4WeTFe5ap
         3RZZ/b+Pa2HTP10fGU9wA+zTftDVM3scNY00DjigMO7tTSXrPhmRgF5S9iIX+pWxyxOb
         ltjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132305; x=1796737105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=My/sWPQ0Fd5jChnVogqdBtukFdVnfO8IKbMkFZUozVxyI8tooelPHPa7WzyZxXVH+n
         hhTbRvkBRwBMgVSG7Io26Zcx4BOctvHsUYthgyFO6yVLJw2+tcj4ITw+EImHrUdrROTw
         uOXSCLD+FaYLNmIGHOeZobDblj9DrJIbcCUFcbaKPbdLAYj09st5XL6fiC8/EFy/1kO2
         EbVSBWI8Z90dO9ToWIBeWmjNRRZNcyX2eAF3Rcbc3U45dn30negUxeUfbRMKyVrZcCSd
         dEhg3kO6NK9TiZ4Srrf5PlC+qvjihst5l6RAZS+f5ATXiWHkCieF3iTvZM8AmjrKnUEC
         tZxg==
X-Forwarded-Encrypted: i=1; AL+hErExYXHjdXPQhS3sdr0mwLwYSC64zkGFB9p7TOUmL3MYmOun07H0eGt2FmCw3boLfhqMq8LKVJsB7d1J@vger.kernel.org
X-Gm-Message-State: APuU4Z/kbVfJi7/8G6JKwp2swatCFoHPPaj27+G2fbKKlnbHBHKFMwe/
	7KmHpvg5/djErgvnPcwwowCXZtd88oM/02aDOxontqUIVsMkmwuEuJXKs1rG8I/j5mjpL2Nyy1W
	fp28C8RNkQhSSfXjHitoG/i0LKFgWAUsCrfIzHLLXhS2DL6jHy1jO9Y2/ge2Sfp7b
X-Gm-Gg: AZFdTZfVQVIeDPor+Zmbk5xaAzjbiTSsiBPFK3Pb6niuyvPGKJ46x7WdGio3FjlHqpe
	WiG7dZ6zEPUpy+xCaQEoucnwFNNQ+R8tS0zxtmm6hSNKQGXSICsT3ye18oRSQxWxAylXpoFz18V
	dMRfzBJxe7qRn46ZyiLtvvo1fjDGfWA2bH/+wBrN9cLWvz3NekpB1hoKXBbF4eTSKnBPmloCwJa
	LOnH/F3TytZF2yvd/K6yxbswOYrn9qTDP1Fwa4UgkXoALHPOaeREOxiCCDxAS9uEvdC4z7uivSo
	nU1JF2ua4P8eOBcNrqUvELyZUeIgMdGwcNbKLg4BLGuERxc9wteCB3/KsjORBXeVd1fZlQarlB8
	NkGE8N5+fGiDXgjnbJkcN264NSrUIWrD22gNia7lijT/nrVcinNzBXLdolpFgxI04Pf4TQg==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28359030e0c.5.1796132305353;
        Tue, 01 Dec 2026 05:38:25 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28358977e0c.5.1796132304851;
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeb9bfsm1247826166b.74.2026.12.01.05.38.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Message-ID: <75d1ccd2-76b3-43ce-af01-92ab0f7de459@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:38:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VBtQQukFhGn9IYHYNTOn2LqwWYuaGQ9d
X-Proofpoint-GUID: VBtQQukFhGn9IYHYNTOn2LqwWYuaGQ9d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX6uNNW+y6X85+
 sqCGbFT665T+uzH/LpoJIOTurxt8QnVCzaZnxp2LZlVlnmplFHfuEbeeH0K9DZklb8P+/zHm+SN
 VBppo9k6JJ2YNNjcuMBuY3vig3HmJMk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXzQ2+0bZ4bR99
 e639unEszsJn7OyGrO5rgWKAR4y3rEMIGee3uVyk9AOBt9OI9UhLwycxEfanzpiQ7QqcAbFmnJi
 gS1I7StdnAfM/A8yrR4xNYPj7c7UxCrINC7sarAUzhihJmP9fTt8gG57ZJTzxRyVlTzNh+MiK3t
 8XiBvQhcLJTXxSeR8UreTKWYMc5HvolXYgjgGsGfc84uwouhMJFoBRFPu55w9R1PtoA8iSdWnlq
 RehdEPcnlkNwM7vSBCTmr6IJ87LsV/TgxkueG/sKYauYNVELy4CrBEvScjT+YNr+Gqe8SvNGYbq
 Ui4LX4TxQK8GR55FFYhQKVyjqL0P8Q0TQAZtJGmJY7XDrUAazkz5np3/3+NAPX1F0fLQSNy9OUb
 keyL5pBw0OLhRtOwhhGAcbsXEbCPGeETj4a2j5Ezxw81wvTFwcJAoXGZMFR4ReYs6kNhErHJRag
 t4ujH6k+74rCZD/SJbg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ecdd2 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2rQfe4_4NLDhh4xkEIgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010054

On 12/1/26 7:33 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.

[...]

> +	vreg_l8b0: ldo8 {
> +		regulator-name = "vreg_l8b0";
> +		regulator-min-microvolt = <1504000>;

This is designated as `vdd3v3-supply` for the repeaters

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,   /* EC TZ Secure I3C */
> +			       <10 2>,  /* OOB UART */
> +			       <27 1>,  /* TZ trigger  */
> +			       <44 4>,  /* TPM */
> +			       <139 1>; /* TZ trigger */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};

Please re-sort the tlmm children by gpio idx

[...]

> +&usb_2 {
> +	dr_mode = "host";
> +
> +	phys = <&usb_2_hsphy>;
> +	phy-names = "usb2-phy";
> +
> +	status = "okay";

I think you should be able to skip this dance altogether, both
mode autodetection and HS fallback should work nicely without this

Konrad
