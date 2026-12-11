Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982789;
	b=CmldyptZhMpZ6wyUM7+ZJA+M49mdWzlUbAHDwr6o9Kh4eDcfflHpM4fN315tX8Sb79wG
	 yniuseCw7fKKeKIpuiZ+AtEFFVGGr7V/yda1VeNhm5pcFy8BoSW7tUq6y470dhjKkiOSm
	 20GO7ksm5vsx7jNEwFGUIX2QyNTfYBcce2lAdlBWMDdaz8D5THiJHhkBo7U2KLP+nF3jH
	 mkSiGJbodmHU3gjo1iX/TBktbnsBsI22RU1XhL0xEZ67K9UW3SlEl/ye2fB5dOdEFUrKy
	 J96l0siPZMOaYNpprHLNTJDLYUgChUkFAAjAfk+GpL5WIUmboo9XzXgqBkKOWNfEQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
	b=G3/GQ/ChDwUjpobSME4Yf4dtUDzGaiq+2x68ZV++3fJli3urary83jVh4YzdJ1u81tYv
	 jQA3eajHp6iGukdytBaiS0fDGBAVU50V73MMhWrn7gSAm96M3kf8Dd6E4CbZCa6PwH4DU
	 /3s/MFfDaoH3YM4rVXCsP1KkLjLy0jsOPIq7w6Hn9mfOkn7i2zFVdNTd1butZ6AV+HC4j
	 26/yPhkhwjwECw/dENZmym1QeXfeq6yJdUoQESY61uycZ8ZOU0V7jlItPE5Gl5wEdW7Bg
	 83BgoZXXBP2xFXfBFRBOKXqeAveKTuxzP3ZgRKoP+TDfy15oleImhK4XWSbwEgERZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31E0606A684
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWCi2956625
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
	m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
	Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
	ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
	rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
	oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
	24/F9w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2f54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:53:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so2458481cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=bIIpXPXqJgRIDB/YYlMJR5kB7zO4q+4psIGY8n2mwNUry9p7Udevi4J6lnDWMG+4CS
         W7YYU5oHg93AfKaP47wXwKQSHESDujqsFvhlTPgn4w5pRlE9KYCrXKCPmHMOIpyNgkT0
         HqCLwJXskgt9x4hLTKqlRQVbq411irirSj9gEV6/e+UuFYqP/tIwkPxUhJAvRctFo8jk
         IEp0JRBrjERjESs3T3rB2mpv1tTL1B6nh1y2HGJLUPcUOSwgZshSMAtPIOSSfw1hZ/rz
         CBEbg4BgzX/QRlALok4cXhnZvo8sRfsLZeZ8nb7zfkXFKUxZfJhDbtPb6BdcgMUgs4Xv
         MTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982786; x=1797587586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=czZs6Jp96H16HEWxQvicjpCquEaQuwBpbjS0KuLI2sO6O+Xv5N8TukUHbixYePiIBZ
         H2Rm0R2Sq3EbOBZHApot6GD1ZX7LukMLEdWvc2ikTh5rzILx1svfG/vFNqoHbAEbC+iL
         tkqlmCGsyg2di9zXiX2kK1c9D/IOzNPbUp/qGCK2Kx7XX+p7yXjAvEBNXGaHGnRONI3M
         +oTN/e4ZEf5EFcpKanh2zeZEMeWVnIohIWnQUchFeEeMg95WptgcJZjAwbo9HPOuxuR/
         r2jD6u7mWh/odlnAGJPBg6+SsiloZCcqzIVIpSvcj2VdoXkz8nOVouHLA/NVB2o534fd
         +lfQ==
X-Gm-Message-State: APuU4Z8c2FXrFwheRCfFfH/aW2BrCqJVnhFc1HUbgEM5FTudisgeifri
	rxxnLQt9cND/A+CZOEIThetB+DZ2GY+nwWYaJMLHk0Cl2sRZ0nzbyFHdvkRphFcMUAH9gHqDYOq
	ZsIbepTKp3/YDHkuElGcMc9lMq//477pvq9Iw6NVuw/cxKks+JzYqrflPTaHvkWQ6
X-Gm-Gg: AZFdTZco/7jnugaz9gEcyN34LBJWlPmcsufa1oyARhmRqciWx1HUUq7dfmCjVW4kRZ3
	MKn4vK3gbVZjg6Nf8tsgeEFSiN9qPyawP4NeAqKCrmIvHMboGx+LLe0GKvFBIvHq+kVdIwN5cIo
	xQB89C3bAt4DCTxe7L30kyX+4ZvSGtWE97IvYET1oWKBb+/Z95RyK48QdSkVgtljWDBfBjwK963
	4TwIMq9IGqWPpYwtqHJJkqqHZ1GWQPCvOpVYUnskwJxAdSF1Y0xBamU0knsUx9Me9bzOSFqyg/j
	hqAWKKAK9dh4HQ5CJ9xkVJPpqTgzovJPKXX/37fY/a17c61Ky2aDpl4t5pPzIF9jJj9P8b9orCi
	LS4G67mhB/9QveCqKTUQ+Cn2iYhUuJbgumLFv0Te20v12kOCSIGTYtvrkG1ZZs8Q9Uyk4lS8=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6275171cf.5.1796982786000;
        Fri, 11 Dec 2026 01:53:06 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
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
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX9BMaGDZ2S7xS
 senukAuly9zNmfuYcTsOKTzaCjXzwvWwRXQuGbMhJ86eeoFwTtCYSzjNX/ECTt0PQYsRHwFJV83
 wCzf1+QWELYctAikHa8GGIr+QIX/NQzkCq/KXc7lY5bYCqx5TDi5KgvE3SsY42n1F7FE/LK5CNN
 jl53Fnk70gJy2dLs0Wg4XTg7J/fbVQNh3udtBbUH6RjUhY6DXyw4kYa3PGYeJmyrHdP6LO5u7Kt
 W97QtVaKzvEMTPF/AIORnhj72fQHDvPvfiwWTG2S1Rey2+1eBkH1UJ1VRsv7X7YGoY0nBMXVNSk
 RRASZ6+0CXi36ZN6lxc6chranS1Ta14/HvZBinqy0xsJw+WweVc2+JFq7MPzDWUDrbSaC4UEXYb
 pkZ3jV/y+BMcqSKWV52QRJ2hJXHynSU+Cp02j/B1zGPDP/oEB2oN79hQl4nu7whr+MMISRvU46i
 uC60CQe2UZwa/0N4omw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bc802 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: ALo1QtI2k-CFT1eIz3DAB_ujeNPhdTnp
X-Proofpoint-GUID: ALo1QtI2k-CFT1eIz3DAB_ujeNPhdTnp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXxKziHG4cpPOe
 Mj9lFKKay3xqi1XUuZBymztAti9xWgIGg2kEIM34I4QdCxO0XXGv144kA4ZHDb6pFtxhKPNDvom
 eyRKLCFlwO91S3CzSx5W3zGZUjoj7C4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
