Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985004;
	b=RAz4jlXg45aCX7tXYwUkCikNL9d+kJZyXeM2kf9D+gT0bvlCmn5E1cgp8w0/lVPAPZes
	 Qn73Zrc3C9gOJRyKeQvyiTQt7yJvUo8VE3ftFB5svt2aLlK8cR4mHtNS+uhpsHYLvCkaX
	 gkMci+rbm12awsqOY/qb8Dwi/+A59Q9I9FISVFUtAntEM+XV3Csu+oXMI6yZM0GhZrssw
	 /FpkWqJv3M7/nhakS7JpKL2i/DmJUg/9QEam9lGF7PE4GMnJFqf1R1HWMHMi3H+E/OhjZ
	 xoJ2IV+mKt+cPjcvAC9GPXQDhWsUM9b4RbXOmiS4VDSsWU8o25t0zGcYCDDane0ATkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
	b=rEwnouQohgEcbgvnMDMbVZzUqNTuryftbi0mBCZ2clMmZLX2Q61EAqKGct/4og3VgWs2
	 kzIy9xpV/hlWfNsQdbPTyd/EMvg7+op7F8GttcTnxWFdLw0Wlmbbf94DOnsws124nLhPO
	 C2kBRWSzJi9UqE1LZZ6km23Fumyaz6xlwwVo7vG+d4Z7NKeGfojYMCuu5Ew1XgZFtXBKJ
	 2uxKzadpmCtO83MzHIQTfNYUKidadHIy9l+JS0DtbYlAhyHiV5Dnztedm9y99HjDeSUOf
	 O1EekuwFnQThXG0J48WnZRyQdx/6ZKYDeXdGEdBSAvpis98/tFEeBchzpQu0lHozPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGlw7Hes;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv+51LqF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672B1606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672B1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGlw7Hes;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv+51LqF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8Nh1473736
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=; b=GGlw7HesOdnrZdkJ
	IkkZ0ckgw4INgmVYUqRGYaeP65PXxcF5Y6VGgArY6SdXY2K8qAJtaU2QH+fgzy5D
	iMgqVHOC57/Ei7YqSVcN3/BrCzenr7jSnlMfvwyDP8xXwgw5CaOJczVPqgr8/YfI
	wC9QP8P/mqEc2dKFAWHGo78zLFBt2TfWVMB6+MQ3tYzsaJSt6RvYjXKWRX3BOQMm
	z6oL6F44VD3fE4QNjTFhg9VnvFnM/xCUE5QFBXHzTF648t8ys1yDrKvrbN07xaMH
	CouFLX1ILx4ABPhd1EE2HgXTxW0DOR7oHHSnHo1Z+nym9csNoGLyi0GqX81X59GG
	cpxQ0A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0vh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:30:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so2391411cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985002; x=1797589802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
        b=Bv+51LqFlyrk1IxuvZRT8b0zfVZxyZysMX4YVnrvKOA4zFfOw8xdfaBmPsLkTPgjYC
         t/oHOASFB4WosIv/BIXknqebXuLSe9JlWuS9O4C4dC1OfMNUMUkUFTjnwmEPluMeF5A1
         a+qSLtykv/sV/PkEREDt7+/7sEQIMVXLW95OqLHyo01JLZxL0E6eoPA5T4IvlwXBlG1d
         r8CNdBCVYdwjNhvCRY85NWDItbMkew+p21OmjusxF0HL88r1FCeaM3z7LLZNmjYdtI0B
         hUcn7ZEzDy03L8h3WcAL4pcf7JIkJCyPmITh2Xq3PhUnuGtyChidm4i6RQ2RmwVpHZt8
         ylGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985002; x=1797589802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ae+wgO/5AEo7Cg7LEQg5tia8f/e00ppv9GJ6GPCN9rE=;
        b=A44z34HQulDPALkSwgrG187swHhZSKI2eoRhY3fnSI+tCLI+nybI7tvpOREMma5pvo
         LNsESMHYbf8/WiOo6XfTs1WE2CWalCyvv/S4o3HG132sG7Yz1Oy54tcrAQOM9w1BuhJQ
         DfTUHsjxCLCZBtjVQ8LnuS85/CLIsoB97+BAFDx3uhmawl81oFVT7yclweNg1AU5NlqY
         ivy08yfhZtzALJPDO3fnazgLRD+9boRSjEFPyFUSfzodlA8QU5X/rd7O7kYiNDdvMQIr
         PTsvkACHTleYT990NMbpq3/SwF7AuL+wqWRJYavEp7SOKUpkXYYv5sqh1bM6fnQibAKJ
         tuuQ==
X-Forwarded-Encrypted: i=1; AL+hErEX7Q9qjW/Pgu2jI0YZMmKnmBiHUdmSq9LA/QNlqUVpK2YVOM7ZSPGvvUYrl89H+RYeu+ZWyuH/0WAf@vger.kernel.org
X-Gm-Message-State: APuU4Z+Djum6oHSS9dfuVKw1ovl2FZxZf49FHaxXYsOiUMOvULjIdkvV
	ikEuTNBBzM5lhVXfya6TZZX38HHtYJOLqUP56eKOS87aZ1NV+kxAv9KeoUnuUjgeldkDU6tw4bc
	E+1Po9nDjvVOyeWbTNPvQdrcDCAx+FR5n1eSc9BF3J86tIo2VkAq1OQxAwTYnud0l
X-Gm-Gg: AZFdTZeZLEvnOfSDqeVD1sXUf7FCSFJ0xuB7sQN2ycmi5y8AOIK/614GrzZw21JAh/u
	RrfZBtqjKMJl3cUkf2NPclcFas8RFS9Q6eW5s50Cs+3lUgQGHcYe6YErhNpX7ACIU6gX7cBEJZ0
	QtdIbFJvcsuBlY/W+EnbIOTlv7SCIQsuYdMM6Zkqk2yhoBYVWM4N5PxFh2GhZYA3sPIEHY05HGL
	t9cgpMkA/ZeItraSwrahNSWgceK5yyM/EDTCLovAMM5v+wwLmWvod5bFZFGi5nfu+GWXOGibZV1
	8O6xqXsByliJaItt78XWhb5BRKiHD7mpsoML/aKOa6uG2k5ZgNrvqyj8F5Fk70kBwQh4eZVfiLB
	NV1BBvBs8pTnFeSx+aMvsK0s3IHIR2snP53XSxEIOWEuWfRfSRofMFo0FBMSh7T9poPiogPE=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr8833851cf.1.1796985002572;
        Fri, 11 Dec 2026 02:30:02 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr8833591cf.1.1796985001995;
        Fri, 11 Dec 2026 02:30:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc751dsm64416166b.74.2026.12.11.02.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:30:01 -0800 (PST)
Message-ID: <2465c88e-cbc2-4979-877b-fefb3a6d644a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:29:59 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX4YroL2ELD4Kw
 f2J39nsgif9wg985pNVZaL5gNDMdwkuSkPesSC+gCul0F0CTTlS9omhtZKANPKm6s0LM+qhPGX6
 jE6h5OuwwEAXqYD+/0+AlE5gEqFFPNU=
X-Proofpoint-ORIG-GUID: xB-C6fg7LAGprX8un3x2JbVKNMobZmhy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX8PzRZ4K3uam6
 5bYkACWpuY9TmK7WyChHkQiLUf1K8HgYOfjg1ZuR7y/RcdFqdxklzcW2v2myYLFI6zNewttTnDZ
 f5SsWubMtSy69q3VJx57MLUW5Lo3kwaFNPIyUPMJziomvp+oU5P5LnLOp6J7pDJkRjkMQ4Sg8Mq
 f74SXiYJMp7XEh2m547sa8COUTW1Fin6+WWDnyZxgGok1lml6mxUed/D1H1UYe8rA/ly+STfYfr
 2/FIa0UAp81LCyJL+bMy4OiMEbJNGIITOl0/1NH9CQWPv0TT6EJ4YXtjl9wzCxoUl+Zgc425LhK
 blfH9XfgS59fcgba0qv5LsL9UTDw8zari2SLdiNAGQ7lyKRtpKRgNTpxngzyNlGniMU+Q3EQ5Fh
 uJoCh/s9XOe7Z2j0O+IkFNAF1MO5NFBkPLiKpA9szwgb3BK0SbPOUX8DMyTW7EPNG6zIqMfsQXc
 VgBqse7IoRgYjDpm37A==
X-Proofpoint-GUID: xB-C6fg7LAGprX8un3x2JbVKNMobZmhy
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd0ab cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=9oWfXlTkBP4cvbUcOIwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 11/25/26 12:54 PM, Neil Armstrong wrote:
> Enable the Type-C controller and PHY on the PM8550b and add a
> connector tied to the USB3 controller to support dual data-role
> and power-mode.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 48 ++++++++++++++++++++++-
>  1 file changed, 47 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> index 74bc0728ae7d..0e68c5a6414c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> @@ -8,6 +8,7 @@
>  #include <dt-bindings/leds/common.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include <dt-bindings/phy/phy.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8650.dtsi"
>  #include "pm8010.dtsi"
>  #include "pm8550.dtsi"
> @@ -1122,6 +1123,46 @@ &pm8550b_temp_alarm {
>  	io-channel-names = "thermal";
>  };
>  
> +&pm8550b_typec {
> +	vdd-pdphy-supply = <&vreg_l5b_3p1>;
> +
> +	status = "okay";
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "dual";
> +		data-role = "dual";
> +		try-power-role = "sink";
> +		self-powered;
> +
> +		vbus-supply = <&pm8550b_vbus>;
> +
> +		source-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
> +					 PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
> +		sink-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
> +				       PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;

Since I bothered you to resend again, maybe:

sink-pdos = <PDO_FIXED(5000, 3000,
		       PDO_FIXED_DUAL_ROLE |
		       PDO_FIXED_DATA_SWAP |
		       PDO_FIXED_USB_COMM)>;

etc.

[...]

>  &usb_1 {
> -	dr_mode = "peripheral";
> +	dr_mode = "otg";

That's the default

> +	usb-role-switch;

And this belongs in the SoC DT

Konrad
