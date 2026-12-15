Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326565;
	b=jlF5iwPS1k3gwDFcshSk4gpESCLWLIxLEW+MPtgn7Wxs0u5HM6Q25I72FD38fAolJ1bc
	 6ylgm9vJuo8isE7fiUlTI3/a63DfyLnHLmt8ZkQiRA11pnmEwsdG3XiZC4MHxMC0mU7Df
	 6D/i5UaYjE/xlc9eGMAthE5Xqx4GYaRLVULO+A0o5j+5udNaD/Gad/FSB1Tj8v7y7jZHi
	 vFX2D4bm5ZEUdGgSLAqtqt5qhPAn6jFn/Oc/TRM7yz0niYN9sZDygcVibjquGA51AOXR6
	 pw0w9T+kD/a5GOop8QR69QbEqgpMkKSfQwZpdEWbQIf3XXKOdjJ6fe7/GbAmNzlgaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=J3TLIkogPgqx15N7OkTz1AWylcjxzAlcdxITcfot2Pl0dGJKDt2ixE7S9L2LasoPPr3R
	 T8JR1b3cTJSkDL9ND+pLDkeIwRALgFdXD7qpWkn0eUSMQzv4+O6GMA4u5P/P/LXnpHaMp
	 LSiXpC08N7g3AaC1JYGFuvOluEx+8iWaSe+ZJCgK7gLAUVhu2tAKswY1O1vfDFlgApoKW
	 aUpqD/y4JcWkxczAtqoeYS0Pk4sCAudBMDksnauUgBEERs2tvaHknlNtskvn1x/9+UQ16
	 UjFyacD8JB57xGzvjyU52K5JVcuMt73ybEh2PvGKugrSIFwHz964aTsJJxuiEr3bYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77652606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77652606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nLlL1749232
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0n7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso11061285a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=PCEh1LluY0z8OfwYpxdoJW9p6xfbWHzW7f+M4DP4rJkQ4mGrEmFe4WZVziT5BqN4Y9
         x4ppSB23VfXh1P6tJ2aBaRhah0XrnPdPxsdl2xbIP5l2JuNQpqGXecCFhEKPIOy7DL48
         vVrh7i/ZFKzeYktVGHT8VIUBHDhgTGVboreYpHKXOnsoEC9KDQAUeW4f3nuXW5feKORH
         FU8Yzx03yq9Fvytwpi4OVhOr3z/yhBZk2JpH5kkXYcxjnPcfoDgL28jOKvhSjqqqtZIa
         0QoToE8ye5bsuPZSePRWTTT6lYH3OQVzAYVxSs5PReJGDmQH62LywFI2gnuvCzRJmLTo
         LxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=uYXM2dxIv/cs1JJlqzq92SUwRL7YSc+4xK7shn6C23pSs9LnTPPexl2+psbbQuFt8z
         D9iNUsZpn9SQXCtNdwdXdADVjkzYP7zybCUgOjfdIedjiBrisaCQIlEhH/93qD08h/kV
         Bs4Np9PJnbYON6CgVgn4geZCwAAYqXnQnBMwP763QtrlsslxXfX9s5/Zm1nGYJoEz2Hh
         51DaVnRHvpuMnhtOetxOPXwYidso/h4eXU2mSo6DKQdf7wRkbadRY3XD2aX8CNqIDJmb
         MHqigByGC80z7FoYkyX0Iem0a0YBSGNec+vAIsDLLKgH7sRO0qUpr2p78h4wGHB228vJ
         WEog==
X-Forwarded-Encrypted: i=1; AL+hErFAZ50YsdhtlxM+4D4Uoe9/v0+zlrBpfDhJkN99LSOk6r1dVSRv/6bj+oFgKbAhNPcFTdhwP+ecOyeS@vger.kernel.org
X-Gm-Message-State: APuU4Z+PQQ1Fds+zz4H1RnQZUJBtdnj/LAnmSMM5fs3fFRTXGNDf+8df
	2jEKiog2Kbgal24ArNMYbWIAVTvslsKLcKXA+10hF475d2/qhLYjw/Q8yuw7tHyg695mfINYSLD
	aH084bHARDt3BjudQLVw5sSjso7KmqIFNCEx+c1sAZh7lQ7t55+o4GLy/G34lR1FQ
X-Gm-Gg: AZFdTZe2v5MdMxeuWRMKCQ26bic2SVYXQrlVxCtomzD8PLSPE5HgZKKSAKkz3xrFaiC
	Jpuf+YnodopteMCGCSi6RcrfF1ml7ygElq995qx28aVMaWTxQzbm8wUHpfZLw6XKcGp1g5xrkHr
	FkGf/EepN4TZxxuIovJ0tAy2T3Z8eQraDI4eQ0RjpS8CTkT4pkvEaPHIqFx0uOxj2j2epFsHRTS
	jqXAppbBWDMOpUrArKAzlTXnJHC9qD40SZBSG9FUy+GqOSHl6kP7GjHks7/I/wgnF36dRFPsFZx
	3Kl5V/HnFfC6X8noBzpTUURiDQ1SQK/p1XZJsA8uWO67WRT0R3OTb+VQjcljEqpZJcBvRU6SFLQ
	SFu+AyjcGWWI6Ys6uY2tqFrLJxx5zZrG67tPtvJguxrrdP8hNTbpEFt/pzrHi9eCDe0rTIC8=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256141385a.0.1797326562582;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX67UhRRACWkjH
 Zlc2VotOeR3Pdfz/gXP9OUdCyJTtI4/FvvAv11YD/56h9Ml/h9RgsQoS6QMKhgQs3fPXaT7vigs
 lAdGwv9kBDwAgrePmSdZCiInKGzLlcI=
X-Proofpoint-GUID: -vQVIeGe2ma5HtJPKe8LWeAE_xQZDvW0
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5nYgsyACrxhP
 p4Ee7ltHiYySscNKcve3HJLgWeWYJSEVPqfd6cAdDaJ+Zvij9WX9XYE+OHTgAmRTHnt5+u9xtFg
 X1Utr4L2HvH6QCgCU0UnQ53Eal4mjWf/c5CXYhrLb4+utQdMJxDimEgewQN77aOwnQe7X8hnOlR
 BgrG8qIfGwrTffnoVq0kpZ4SUrpYgTRhXMbebpn0GiY1thuAnEKjdO7dBfCFMoNlfT/8MvT6raZ
 OiK+nX7npOqdP+v4r4ZIH3i3qvKr6iqOnXFprrQ+Zbeaj7a5lFaF4BDohnXL8ZrMz+Fex8FAvX/
 IqtKkaOq1EBqnnha7oXd2/kMgg53pLhbn66O2UbcCTN8fNUMiO9CqcE6blIKaX5xwVJM6NE/mzA
 nli3+3B7QiwfuOY4ifjcuA4CRX/m4vbH480Qq1234W2pIt0mFLuPh3/3zQLpc4Jq48Is/mHQIZ5
 crLSMCAaB+bFC+vmWaA==
X-Proofpoint-ORIG-GUID: -vQVIeGe2ma5HtJPKe8LWeAE_xQZDvW0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
