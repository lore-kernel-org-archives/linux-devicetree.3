Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983147;
	b=aeQcN4ZnQ4N5xZq8ZvoZ5OuFXwWAUsdQq43VZHbM5ikGaQOMgXDSNwbZvrenUzOyJGOF
	 SKPTnXVTBMZNRCjgyrkL3LHmY+RJNjouQpt0fuF5XRdjCvBA8hPNGem6Jbt9dSpUgFQ3d
	 M1LgEe91Nx/yyrCSKeRS2Xbhf/US/8bXLCYA0/0qY1A+bYLFFM1zgR2HYQdiG31WrbWnB
	 8+f9gr9kZVQWCnO3i2oa/MjJ7EDsoWlb96D2zxkV/+/2bpl39JBvgZN26nz9k1NnROrnl
	 lzH6joy6QziN5RqZX/fobHg1mfL4ITa84NIiD2ocxRjY3z9bA9mBRq/tx5RQiW3uQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
	b=G4p9tXvz70Cvg60aGuOR9wiIuh0ilYV25AMPUa0Bs9D9ktMN5WZm44qnG6vo0Ie5+vKa
	 l5nEuWEjJ0obAk7zeZeYKypzSAiHFNUlczn41cbj8bkteAkT/o8E5kqlAFzcCEwVhFZi8
	 n1DjG5g1mCZejueLQbBl+7WAk+ICmmOtohh4bmNQokIepxaWEsLBWNNHBo5QuKztnFglu
	 PzNiSw1z8thh8hncYJdVSVjXCFbWK4XdQOCF2J6sfqh5iaCJi3zPyctXIAMlpoEWpPwnw
	 Lmag5NkuLnKU3F2gvzzOb9ld1SuyCjmq7jCvvPCuHE+qM7gEd3GlYUKRFLGCK921Yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1uTerlC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LbdLQ/M1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A772606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A772606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1uTerlC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbdLQ/M1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVO33513026
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=; b=U1uTerlCJtxfxbS8
	No6Yqs1J1ZgmrcljvmB4F46rotvojvV8EoZe5IlWBzsBX2a09/cRUoBEpY24rlXI
	ARRzx3mRGZfE3pM5LB07FWujipyb4l4TcjvssNcJWw4KEum/LOgGkDUFKS+xXlEk
	Q7FNWff5nwvDNp7aUbuqB1mMOfdBA2FYyY94HrsRxvY0eRC7tvd6t+xcjzH0FnCH
	EGTl8TT6qCJFh0wYa4GYVj+c7R3D62HhqNz2yaNhgQLhgxAkCO6gj7uuA0XHSrNR
	eHpWGNOl0qik8dr6eyDGvV4mJD2/IbesBHHlAmbwqyv/WQIoHF20suB0jHDlTuXJ
	l9y5DA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdas0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:59:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so2303561cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983142; x=1797587942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
        b=LbdLQ/M1JeFuCzARfxVHvDnw4IHSmQcNgqqZhERJYhmmwEzSXk5UG7+MwOh9GStsXn
         EWGlwsmwGzCD1WDKJ1d8OWHz/tY+8CeHZJiGpjRmycKkykCEra649sB65NBoLgewc2Jm
         E4OCucQNbWY4jxTp87uczHl+Lc4aDkgrOwRP3sQNlCWA4G83lMlVABLA8/scX8HRXE+D
         6kP9uyb5Mt53MRHd+0qQ1nLPFUSIJOcEaYy/hFzMaZyhg+wxFHkcZ7DT3/xHHuVA+lGT
         F/GZRpJ4Dq3KJXkGH5ndBFWEUW7AtObH1bvNvJtJEJTS5BiY/HURJ1F3mzMzvI7r9vaa
         oDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983142; x=1797587942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoBBA5JedpYysMdm1Sy+g9xLT4WOtZHMEnr5QjgVFJw=;
        b=y4MxmXTtuzblcZJP+qsDPYyrA6BXvmLtVqPudYU6LU3CDHon4uVxbqNYp+3r2Kh3Z6
         Dxve4wPfhgaFGCUeOCehuO7W7A+/GDcIALDz+eEctJJJ0KKpUqKwNQjwudrj7MaeFwcy
         KvhpON5Yj/ocZquZUyXjcoc4oY1LCyCOFu1cfgvNdAOLWiJMJ2VDP8W+LBOMjQSmSFhe
         xOjvQ+LUUKD9SmEEPvAbzJ54CcDu0S8eBxT9vyNaznI6IA2p53H3QFbNOgegz2X8BYer
         sctIYHWBK1TVoIlLhRq93TazgmMGm73W00w54/XJC0hCBy2Wc22gMiHzkGRID6Zt9pG7
         lsKg==
X-Forwarded-Encrypted: i=1; AL+hErEQSugOhxpSOO9BPhydtB3cyhF7koZnjh7RCBc9NbJZV8/I+wXsFB0+LzsUIV+k2dIeZ/OU73DV37+s@vger.kernel.org
X-Gm-Message-State: APuU4Z84DYo7ImsO3Fu7RYBrf9QPC03e4Gwpwf4nceZ9nPZK3Ulv78Ys
	xDOtVcpFOnllBX2Dy2Wm3udiKBVlW22GXzcBYeTUnTg3XOh1RBRfbrtUQyj9hWGzCBVSEFgOCI0
	CC7FByWZELE9CLhwFfseWGovqAFHJgaiqQErJI6ilqgxgdexmEGjM6HpO/VJ4TTro
X-Gm-Gg: AZFdTZdrUQdDz2sXBrjDOxVNHGarld9ljyGIRZ2SjxcEJTTRLkyKPuznWgve9DOqX6r
	vfOW87ka9KMdGw/fenlV9EQ5vEXGx9tpTuwXtZxF7BSpLN97oXDgozjszre/6zB0LmYnWqlO5Uf
	hp1voqeEo3+dXhkUP72SKeF+CBHuhpcq/lAAcyAytbBCEHySkZwkAgawAnzgPzVpJVLanPaRZqN
	IaN5gO3F7qOO05kL+p3ox7FLv45WFjKfl9RUCiQ3JkK4SyV/A4dq043lsRRCDBAUhFzQ/QKOs9A
	Vrz9E+zDrJb8tPsg7sn0eIT4rXSTAb8rrii2942BasfIQwFVnpTt0TL7QI84anYqyJ5LDFS+0UI
	z4DWdvt1Nfmoiak/jHcG9ZD8aoSKdCLqktmBdNKbWRk4EqQlpKExp21Y2k6yiiOmHjUTJA1I=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr7817321cf.1.1796983142471;
        Fri, 11 Dec 2026 01:59:02 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr7817201cf.1.1796983141974;
        Fri, 11 Dec 2026 01:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm63235366b.33.2026.12.11.01.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:59:01 -0800 (PST)
Message-ID: <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:58:59 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator and
 Type-C nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pb9-5ua-cGl3Do1kkXZfuvpyD9RwzynG
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bc967 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=37nkqK6o7O8QifxbBp0A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: pb9-5ua-cGl3Do1kkXZfuvpyD9RwzynG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXyfaqQF2UOg18
 iw66WvmGJdk6kwSAqL2QD3eQRaib46WnxhZJrXf027IgNMRIy4LNZ/ihKmPiG2JCRCTwomQhQNX
 GDLwTjc1yEnI7JITKFcWAjjaJF/+eMWu0V4umwvE5panRoLO8TKeAQjNGJ7tyS0rBT9ygihv8PO
 SUllRTdBhZShgL09eQ3f2c/yBHE4xgbGtcf7w4EFxW+F0QoxJJpgNCMzTfcQRAm0DAcAuX+5j4e
 P2zQ77t79K8xps1nv7FDK0c/KTXXaOs/3gG8OL7eYtJRWmB+l9CtFZQiZPkTb3tBSiKe4t4bqVh
 rs2nx2Tb9kIECdBLWDA9OwMl/azesxUp6zp/tu/vJdFCwqkKN5NuW0eS4WTl3UBIFcV/sLpaS8i
 tyQPAFePdmYl2XAh+WTRwOe8qtGudmKM8flLr4ezp3c/spCTU31QXBHallwdwr/CuDSHQijuaJ6
 Ad8FeqRK2p9uZU4XJ2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX2CTkGzJMTrLG
 BSa2r/G21MaQ4M/1lkcpjX/XQmLzebObBY9MDQ3k4DsTfhYBqzJ3kgrT8CIJi9AoPmZ9Puf1A5J
 Xej0yWr3SI8AusWfRbsodRtS2XS5JtY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039

On 11/25/26 12:54 PM, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
> its PD PHY, both disabled by default.
> 
> They are only usable when the PMIC Type-C block is not already driven by
> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/pm8550b.dtsi | 47 +++++++++++++++++++++++++++++++++++
>  1 file changed, 47 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> index 74d23b8970f4..feb2395e920a 100644
> --- a/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
> @@ -45,6 +45,53 @@ pm8550b_temp_alarm: temp-alarm@a00 {
>  			#thermal-sensor-cells = <0>;
>  		};
>  
> +		pm8550b_vbus: usb-vbus-regulator@2700 {
> +			compatible = "qcom,pm8550b-vbus-reg";
> +			reg = <0x2700>;
> +			regulator-min-microamp = <1000000>;
> +			regulator-max-microamp = <3000000>;
> +			status = "disabled";

I think

/* Owned by ADSP firmware */
status = "reserved";

fits both better

Konrad
