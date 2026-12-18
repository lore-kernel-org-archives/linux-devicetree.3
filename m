Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=fjkGomykFHzM+jwLo6VnHipSbPDBz4DtX+VI6nw8EKzPdjHE3+xb1b/GM8MJgIiypjw3
	 SGebcQrK3uxh8i7eN6+lICr8DVHfKFO/0h/EwlDvVbT9kv0hqYzchLCbrMrAqASKw8lJE
	 lMbhArCPHzKPWoOqvpA0ugsMpS6XQSuqfsoqG6dSg/pRHaHbaoZsZLaVfZCszzqofW/2h
	 XgI9qO3rL768ECFpooCE5+5WzTxiy1arSchMl5BDh9noC+oxCavgtheS5Jr6beII4nS+t
	 x0G0EYAvx98UPB6yHIAitgMBGsKtf6N16D62NNYKnpc6vdR+dEfyOkGHNai1suRvjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=TtM6PyJuqWraEzbwAaE/Kw6eemu2jWnV1hMgB5xpYoMqKX3k+in9S9upSNPFfeMfzTvv
	 8cl39QLnBNp5pZM4aASv7/GzHtFbJ0lMulICQGmFFkmUMbBn6hbCDY93UQCFReARxSQsY
	 U8hBJ9Or6w77o0j4gcy2k4yT6jWvLViUJ1w19+5ghlQ4XNmodBuAnVfpgXQKAd6RUNDz7
	 J+9FsOpQGQkjrjmYoDEtBlZm9K9v4LFupEc8br6kN8RDN4KunyjdQgqshE07WfL0UR5cB
	 erIEqB1q3JV8Le445QZkO6B4egehVKlKDThtdbZMBoTLr88PnSvuxQ7uN+6d4fdC3zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BEB606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BEB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3tG2620347
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abuf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so133912e0c.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=ds1PeqzXNzoc7B7K99T3+wSE4W7OoIIebUjLh49kKUAcH5BX/DiVHXhAu3nPkV/MIA
         l/nj9wDr5FzkFRNxVibL3FP0Yr4JlViNCMKDZPwsV2Me2IsDFslcsQMeYVxLkOxEtTCM
         VLwflfs+0V1+qblxHEeBlM83lMxKc1+t+rZ/YbXaUYh4oBFljIsI48y3PEExVEIGX+1Q
         NY/bF2BPC7xVjakfGSa71gb5wnKDAaGIeWPQWnc9BHusHjyjl2Z82bfoQ9ET0sRrNtpW
         OWbtkOWBecgznMkSZXd7jq3Y9Funxq5Yowd4TE7kQqmN1LqhBDsPyeTxiuS/NccJDiPk
         boUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=l9ETCSzflzuIbini50cxd3b32qdc0oTLZON2nCZEXwzr3HmqEnmcaf49i467OIu8kZ
         KUkhIGYATI0MXH+TpwEY0ChUdvmrdtNCvKZGiueNjHmF7cT60obXAFPchOcy4Bag3bhE
         uDBRfrizZZhyqbRi33I1NWNsLcCkOsVeP0fesd0FAaVXaw8QfFgOxE84LQaZXEs7QQ0q
         NEE9VQbQ1PD+NX1rFqnr9yC4x08vJ5sFjPiivs6pCGuiVSwXHw0AufifZ/cGBLKF8rbO
         8gsVeUviK4k9jkbEXe0U7l7WWOB/jmUfSC6UqAv5JuQGLG2sfvIiFHCkD1JbO9ZJhj6j
         8LLg==
X-Forwarded-Encrypted: i=1; AL+hErEqVCJc5pYJsWi59w5ia0aKQ3F5LxrXPlkI+xKgw88eba46O1ZfimJWz6BrK2RwIJu74jN4hYPWT+SG@vger.kernel.org
X-Gm-Message-State: AB4q+uGHZfuuZnEGB7nq/c+2AcrJFVPWnzyJhT/z3SWxpqE14F2YBsnX
	tbPisheUE9obNxnNqSVbpgHxmpQc2wQiG8a/NOjboTfCGdUT5SiLGkpENZDZC5H+rDsBqrqrxPm
	5jy1YdRuTIZhYj9KvevKemFQNHhTAgDdA1VF0F6dS5SshxPoDvmK6cJzIwM3wYHYY
X-Gm-Gg: AZFdTZeFCem/3AuI3vuIE3T3kz4x18g4AlV0TugLMFuGTFyDe648amCnsxuIdpOD0ke
	b7egMxBb721LOHIIwA6cdj5PVg4dyy4TR9a4P1YJ8WsPDykEw7BMau5P5f+Uiyg+8wJmi8Vz0nW
	oZL+6EO5ZGWw+Y0sriIjIaojx2BEhOeiKNp2ZhZiPUkNbpQLJZSkz+feEETyOsQ3ukkDbcV9eMp
	TLUdirr1PooB35af0iURqtOrcKQTrzW78uBqTlwCI2S8bOs4AUK6B8sVxsc+xANCesIkWqoRSlJ
	bvsi40oJqaE1ZWSj11rCbFKNPhd4fv/Km422tvRg6fn69VPlVIECKWHoJt4fa+Flbk7xqTajKc/
	p/PYtS7zdwf7UGxESkq2b44SV4I/NP91DZwRFFMgm8WJpfWFH+FWQ1xhBguU1GmRhtouJVXSpj/
	17uJNVpQ==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr633000e0c.2.1797599822068;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX60Au6SgZMuE8
 ZmyBh88mmz/LqDxwbWu6mWMUn83cteyQKyIXxrVu75UVR/UTCmPEBMoaPrx9tpJKFzodISEOSj3
 YZs0FQ9dGI8rMMUrob18cr0KCL8WVWk=
X-Proofpoint-GUID: GNXAfWUrm8E1ZOkodgWMkL7WkqXH7qsi
X-Proofpoint-ORIG-GUID: GNXAfWUrm8E1ZOkodgWMkL7WkqXH7qsi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX4g8rrxODTDCi
 Px0rnUwhWRv/C7LpsTKqv5S2CVcC6qYzX5yAmtiGzQxysScfuJF0zUPZ/Rm2hb0pB3KIAP0DW+e
 e0EtN9eB9FI+iab0PIznvC1UyUJ6TEPQZlFARXp1bsLov81VGk1fV1rDoUcP506UFAEGY+d6+rz
 uv8xJyLx44CJbH224KThm/MnYOYdpxpaqstVuKDTiaJiDuYq0NIvFNNB7srt1WjRLmlIuTw5OPI
 vZtL0dqNyi+aKwsHfAXZoqfTj3RsmHu+CYzdpiNEttXSszLokuKj6/yii3WJfEqe0Nk6Q31lLSm
 H+4znPCROE9tbzUYjrjSGIpo86wORX4/6zleDnynQPTNXhzOVfENRxPJsCFsN16tJI4qBIdwqBx
 qsin/189dRlqzE7qAZkTjPnt/RbsijQt03RUtdq5YOe2vSTq73cAfNQNRHr8YlM2Tod3uqeTNkw
 T//pQ7qDCFpvKyGxeZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
