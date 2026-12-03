Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304566;
	b=w91P+NkVx7VY572+nnyXkNuhSJFcEYE5kRrKgwxIkHBoRp3Hm0fQVCFOkLnpVxZ5ULn2
	 d0aAQuYSxHXz2WYq0aRskgpgeJoawKf7muJ9mQNWo+BKYLLPFWdqde5aj1OguClOof75A
	 0Zi9SW7FGtRcDpMfEIkN41n+/8uQxHCRHZhLwq8ILjQcOXRt+BpZkuifDRYDh/U8uwad4
	 VhlmnwdDu4I8LJWC0DTWGs2UgjhEllH8cutPHn10mdAlmjUsg11rAo5pgCzeqM/zAtCKB
	 3EPRILwdUvOtkAFqaBPHQZ4Chjsl6c3/yabL/Yx/VWbw88KoG2NjDFKZzRlAczc6gbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
	b=pmCu72kJSku6DrMHOO0fFUlo9WX3w6D2sbJae02hrmJpCnVJa6KfAWP1gOU7UBT1CIqv
	 REGWiPdEflpuvW3rf2622Xybv+9nz1jCuAbfg1ESpcjZ2OH9oll3K8I5+11pnde5Tv3V5
	 ChrCT3hA1VKKjX9twbjXdRF1j7RMkLB8bLZBoJdaJd2nj7RMiA5XykDLKb4emKadsdzxt
	 pzguk/5ITjIZ6OhK9JFSCydhXmRNN/b+TMJq8KUffFsNdzErpGojvlMSYWdideoCbxBJk
	 2J/3Ip1NiKnj52z9a0N7V6/86Dim4zBASeY11TneEwZ6/IDt/84U9gfO6PWm4tSbdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29B9606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGEgX2283144
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=XkSMNaMzFZw2gWuI
	SHk/01Dstz7rwtNj0ruJmGk1H8C+XvrYwQv0Jc0x5w8nP3kh2Mo1+J8si34L3S/C
	mgOfxkFa//zAoV7zII9LiWEShSKf4h5VdsLLpnmXD3564dD6T4+WSg1Bc2UbdJNR
	MDfJodqT1IgLaguR527OV7sY/02nW3Ftq2JfTBXOqIRvnAxAoZd+0UF+6OhFmPox
	BC7cdb6v5HO9BUa/Xx1GzHkRZ3RZSsGBG+Mqyt01xUj/qxiIPAmMaOpeVNfdBjP5
	5JT/DZ9bObuHNTQsK0Q5q88JmmywroGbj98wC8MQS0pXOZnzHmQGhyNJn0Tc74CW
	SSR4qQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29n47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:29:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso19072321cf.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304564; x=1796909364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=QZhZAsNoQR0ohFbsgGxFZVSMuP19m3NoSVz6hoVf3Z6BlQCZJjoSBvT0dzGS6Zmexv
         5P61PLLZ35xChfdAsSpQq4N15LZ0QP+Z6q+GHVuypgUeVYKIgp+jWCYYRL1BAmhL0K0j
         tCTDjMypuVhdNj67TZ7+THBX/YwN6YOSdKlQ8nMJZPR6u0N5jkjrs2QiZV18jABPse+E
         hSyTe0YBd37Dh0yocWznT+f+vV6s3jN6acr+BqZA1VTn3QfEMarWWYdN+hGydjtGE0b8
         nElT2CPpXU5FXCFHlEePe0b2J4/xZcjlGB5Lq+kXHAskVmWgcRmLPItT30Um6Xr/mfwd
         QfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304564; x=1796909364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=lJjVRRldGLUjcmeTxk6tuXUX+0p/zbxvxbWK1MtM1wxKxPH1V7tC45I008atZi6hkj
         QkctEsJWWhlgSpRuZBNwMXIV0gwA0ehD7AgjSIGqL0t9B9fEvjOxmExlUJ+Q3guSvf+t
         ELjbhE9VLgQxmIosVk+6Ugk2eNUJ71ojXx+2V4tAbTG/+4yu6PifivN4AkDffXs/PYky
         M6gGow9RwYLTSwSz+PFMyqCeOGrtxkhNOvE6QOeNAAJtAxGRRFzSfUYsTtDF7F8FNdS1
         Y2ZO64zW0+AazQCafkkrLX6UwXhKn196nc6WKgJcBwQ7yEoHp1VuFv/Q4XYn61R3q7Lu
         Vf2A==
X-Forwarded-Encrypted: i=1; AL+hErEug2aqM7+PQ0G/mPEAStucJNgnCkF3t/2blnQfNKwR37+8TvnWcftYw9waeZQAPZ7plw65H9d5YU9e@vger.kernel.org
X-Gm-Message-State: APuU4Z/7920lk2Y/NIBq97FCFH7iYkfyOMPEO5pnF604N6BIBL0upv6L
	6/ODfF9vWVgnszU0w+DO7qS+HgYTOmADGYUXPt96cAolwet5FRJMYtWaaMLywqW54ARSm1qkFcy
	BnwTfIRhc53menjlG4zt87RRQy1gdIvhItpWAyhnht3HbwrsvCWtIu71qrW8G9eyT
X-Gm-Gg: AZFdTZdOdEZl1amZSEL97rBqA044oqKyWiN+YabV+2QXGPVqVb9ZmqLBEnC4jNQ2MsQ
	rt44X9khZsbAyRB4hVpeAnAwUlnPvWI2mgDVIXjX0JaFCFo9WGC8C0+P7zs2QWXbUofENc87po0
	ZlUOta4kG8Pl1BBhaLRQJJ7OiFy0B7gbYVamQ1IaWICeYFYttS6Grh+jOTvb+vVLZa9ZBERVlvA
	YnfpOCFupkMsHt9zCMOLDJJ9SgeDqj1A2xnjs/VJ+NNjbqV7uSLzyNkTCdJ11xcOu4/1EFFAb+w
	Rl+SvuDcwMMP5IilGSTexErUZw2QnrJdTMIJUW2mdEbsbEfJZQ2SLzff9JQvj10IyHFReijLlGc
	TZJFTbdWFO+kErGfwSovsBkvJeivXPAVqN9kKmmXJ+6Wz4IXx9T2KQMBU5fOddHVTkuEPtg==
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27966301cf.2.1796304563771;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965421cf.2.1796304563140;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:22 -0800 (PST)
Message-ID: <52937431-7806-4372-961d-2c67a662eeea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:18 +0100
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
Subject: Re: [PATCH v27 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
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
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX37bIZetCEhBk
 2JYVVs/SjB2/mePDXBzDo2RcMTaxoG29MIXL4m0OBpBEuh5NxolkJeNTdcL/73BPOFMGgptb05I
 FSb3quGfZu9uXfCOupinJDfO3zNcxxU5tqOb2bGPakJHajYK4x3GiXImqg5P6r1m1UAHJZfgpYl
 IEg7gHYUD0ByoKcNmrJN5ejXYE8gqYin3zqdy6/EKu8vDTSGwDmIu82pkWswTETvOqBop9I4LFG
 unEQbPP3rr9s0DNDat8LGGfl1u4rXD3IsIQh7rrYPBjsIfclCZvMFBJiRn26I9gDmOscj9S8RVG
 XOoRIurTLdsZ8f/lLKbN1C8NzK802xTAdGq5td09x1wXT40BT5+X3J5pKSZENXS1NYM5Y8Ks8vd
 AzYyXvsTRmHR0Qg5NhIm8W9XzNlO4B2DHFccjMN8x+UdqyBy5sUwbzmuYZkI58SCgl15lSY18d2
 tvrZNi+qJefORRDTUZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2cTbi5bmqtBO
 bIxXBkWYSPBKnN441F3VRFgID3eVX+dhG8AlS5Mpv61rPVc+S76C/SxLXyjHAAV6QvJ+ak9Nu/i
 SxM00PSqTIKXjEEdlQUYoE9Ttglzt+o=
X-Proofpoint-ORIG-GUID: RGHsukVnGK7MvaondeCG7uJzzoWtBwcW
X-Proofpoint-GUID: RGHsukVnGK7MvaondeCG7uJzzoWtBwcW
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116eb4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
