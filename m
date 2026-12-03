Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304582;
	b=qaDJXPeCvlLT6MRorfieIeemQ6aO9bKSj5ir0GdDLZnpNjJHS51sajWl+LFV1tozubnZ
	 H3dTUEBILDvQBTzdHNPJXFBto5DIQcRa7ZWtkfOVpjxolqlgibeMGZtF1dDp0hpRoTFUc
	 HRHneBQjWslbI8QmQtNXK+DffQ7DyksQY/dpAdtL8gaG2o4uM/WHaDyoFKpNSmGgjQa75
	 E74fCKG77EdAxN62G07UXxTP8M3q489u3SprtkxclHMSJpYuYEN1w6Vl0bHeHA9GX6OMZ
	 9QNxxocactz0e3JRJIMnQsL++W7OcMS5RhPRg162gaXNJ7koQRfBfS6RicUYkfp9HIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
	b=UWQJh3m1+dVXq/Tz7ai3fsJ2127G4d9XOtPnR27/jK36rLF4kUrNqu6fPoeWltNj8mVO
	 VI8ibwLCOJbP2WfTbYFG6i1/aO8kHrrZK3cZbks+hwlbf2dGfTNVAZmtSSIP/kvDKJhkd
	 QSqGQ9sGw9h7/vJd7GifRKDRIluEcX95XHyAdNhWfjUY/6ncDdDyx9julKN7hgviapnJo
	 zj+KQ4OMYIVWQWRXALeGdjVyWCYFUIuTVXuZeDhBeMWE2Ux9ynqgrAPZJRku64zqsObW8
	 cCPc+j8qYmJL93tzGQ4H5UtvzJQhrd8Rx5DehwR4z5V7wWQI6zZBE8y2zp4tpQkJLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/vDmpik";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5D5606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/vDmpik
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSLb757120
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=oCCqpq0QsGz3xKua
	q/SxhGY1v2A1xirEsfFsVmI4FW/P+nNZXqm5IURshGwZ7IuQxfI6aZKs7hF3Apjr
	Gf60+1D32FwzoxZeCo0JRS12iTfuwP303tuLQRTjT+9CWfLkZOOSturpa32X3KJV
	06jzmdYnzU/su+HSb1DNiU+RBOMo3Okh5sfo0pv/tkjlcnjpLLpXMIvHN/cvwwea
	J8azB+/O6LEB5elHBJzr2GVq1MK94/jnG4FSBSVarS75qWL/LPetLqy+2xclNkZw
	oqw+ZJwIUrM9+d9frMGdNHUK14kVWjZ9tqdVIiojykx+CuVh5WxpdSmRUWRhPQhe
	S78wgQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhutb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so159587785a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304580; x=1796909380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=f/vDmpik4K95/eIdHzs3x7S5jFMhL+dUfI68YbI3k9ka5feQWc1a6A87INendA6pKD
         OUZ6Jb3wLVbBD53T8CHWnnripANS65it3ZLLTivVx/xtEl5gc3bm+N3GDku2L2BTSnB8
         jkyPpmmia23lMOMByIipupliKxTpTROnoHF83IBSH1swlLRzEFnVuxiEN1BekPT+YlaZ
         WabLGrgxXmDFDevtD22w/9+1HmlASeMo2yWZ9lKoaZI0PIJm2AL4ZYOq2UBQxIUMl4GA
         F/x0EEf9hr3i2mqoP89svcKZh7wS4UX6izHLcwKM95G/nPXH3aOh31QTV3e/WsaSb2Kt
         ze2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304580; x=1796909380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=m1YNuKe7P5FgPWYfJmQVN+NINNVlpY3IL/vUoT0gswdU35i5XbJETaWFi5bKOOvGrY
         gHABK+mNHyaTnjM2R1OJO///mT8LaQaIxJtb5WdU2V7QNK2wPavCfGMfQIdkgdMPZ2J3
         Rw77znaxob5Pt5naKy+jY9IqU+b1e/BHxXSbFfnFNSvjJ58RH+0bUNXJWMgOxo/1E3ka
         savzSe/mRhV7mXJDMPIEw4LQDQd27onmqjrB2DbcO8t9bDZW7QrGN7ypZaIi1JKXYelO
         c36PRcNQWnlitMSHKNebgbnFjeQV8no3oZC2pFyofQ2auVmTw3MAM1qA4SyD8+xcNXgd
         p1qQ==
X-Forwarded-Encrypted: i=1; AL+hErFfT1C6Kb9LvL5wc65CT1BhsFRWAyUaRoPnMNjtDB82C0lj+dDzTcdfBqGS00gc0y+oFhdoaciLLTDa@vger.kernel.org
X-Gm-Message-State: APuU4Z/eN+2ZfN7tkL3ogT0OCy1haXu0f8hAviW/nPjrGQk9LdididQS
	zf0n3ZnqaxaggOI7WcueWA5pY6l8qtwps4TdPY6l/rlUOGOUM3vrKoU6o5aRICt9eKjsLcADvLP
	i9ItgmG69Dm19nuY3B4TL9N95twpvQWxGfD1NJe8+e7WgoU9KueUkrfMlKBWSjuuI
X-Gm-Gg: AZFdTZeqFz12MMdFHcUqO9iF4cVceUJyMDtWc9wHdJbRaAc7MMeBIquX2UgBvnwdZ1l
	70sZfyIGA0fGSpwLHUorM//0lWT+ca/3WewrJ+1XoHS6VK3Tev7RLpXzdL7i6jQ3RvMrsNOvLM+
	FeYRb7HM/bsxl5sGC7Zg40C9gAlSfHGXYzjVVTDOcXoL7nSvAvfkJbM7iWYFf7Zbs6JF5dBJqN2
	I7nkCCPxXKuYO/i31sBVSaGN78yjWweOQg/laz+KeMbgchxbSHp0zH3T1TBqnW1t8cCZP3Og/Zw
	j6NfczGlcIhPaLTxMu/UAsrdWaceWqMLXYvAVoq6t4ybYhTwgPG4Zfd6fLnyo/0j+CuRZSYJ89R
	UVzblHLNUByjtlVH9k2Ht+2ZBgIprnRYRIEEhesOutcfgaq8kPoQXDN+faL32ueuI45VmYg==
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32740285a.1.1796304580192;
        Thu, 03 Dec 2026 05:29:40 -0800 (PST)
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32732885a.1.1796304579675;
        Thu, 03 Dec 2026 05:29:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:38 -0800 (PST)
Message-ID: <618c165b-4086-4ab6-b5d4-22a6ed080bd9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:36 +0100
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
Subject: Re: [PATCH v27 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2HKAzKedZx8U
 YdFKC9vqrbbgvBd2CJvZjMxKUozx2Z4i2/RPVQRyq1YubKbXjUYcuga9X6NJGpkiWfTv3ofW6Mj
 I3lM8jEpSc2Qml2ppxJvwdrz1DAsm7v4+CK3CqAAFtdpUney+tf0CeyiEhqWN38rvb/Hu+eGPXc
 ryIfJbT+3T5i60Ka6r4/nGVoM3WBgxVe4txpsFLkTB6ALrhUFqXZA615r8GOTDzFg/YVCdI6mpb
 6Rm2kYLPUuA/doxW1HqKVBP/s5bEZeIl2qyHcBtQnlX7gbdq5XHsfZWy3kGz//JplYUe0NgaTuj
 1ud7+8f9h7YyTm6hyW2wj1GTC1IaRTtsPJhnjHw699ItnIsb7rvimcwKu4wWyL1G926EzsYXZDS
 /UAQtOcXHaoDF5mlV2E6OA/8gBvuToJHBLoVTmaLSr0Kl/Ncqw+herbGYSpb7veZXR8yNukndtl
 nnyDqqCc3XfzcSN4VzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX43Y4dI56sWOC
 rcYgfynBjevtgc9EW1KzRCNczey8p3V60rauH9wW9xbumZgXQ8/r3h+osXI1X4VLM9UllGQJW6L
 pRM33wE9enqbRJG6zDwnK9HWeZ9SJ8c=
X-Proofpoint-GUID: 3eMzUOCteH5McKSX0qUTJ-BMhMjFKXda
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ec5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 3eMzUOCteH5McKSX0qUTJ-BMhMjFKXda
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
