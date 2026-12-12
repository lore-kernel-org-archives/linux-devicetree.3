Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650713;
	b=lyHZG2o0dvz5Ake6iLJETkVmz+jt7vuq7CTVCzM1zcZJnPod+6rnsW7fAIgXZKZuPJKp
	 5qVQa/fBETjDms8w2+FkjXiQA1TscIQlOrfHijXNwGQnMks5l683xlH4PkPIqD2H6mP6O
	 4rmZE5bBiWT5+rvCLK42Y1F4HqxFggk/bmjB4MoEj8xppbUcWilclpiOMNSHwBsnLUW8B
	 I6AkRUbhB33XP0HYAYt5LSAthR/idL37qCik68aUsopRiN30Ja3qm9fG6bxX3W6aasg8F
	 DJA6NYysY+873LJF94FpPIZwGPRCJ/VNfIIwSUP+DQGZ4JJ2ZCPH6XfacRVc3pq+1VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
	b=SG++UpZdwNz9ns9LzSeM73cwtLWom6cX7RiITJm6WP/m/NgR/hGb+gjE4ks57IX3/pOl
	 RYBs+zrgDDPAZqUsiEMwPbj0+g0ftwHFppFWvGn/ywaQnj5XS0A9RQO/r2rB0hZzKOFED
	 aTQpAIwi77ppeDa+uHffSiqUFDI8NsL/eshvqcyRRCjnDMiYsTIR2wUanMr/ei2Z+iEjx
	 VN9mPcBEgg21xIy0aH3PScp/Wg8Dc0AjNoyuUKzxGmAqrRwnK2xfxspV+BTluCqV+K0sn
	 yePN9x5/bzQtv3fFioOmoQqAz0vX97wW8iFE/fCAjqSLFxITho6S8jw3BZ7O+iUpmiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196CA606A6A6
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196CA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxdwJ1751395
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 13:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=; b=Sr0dCbInDOn9NBS2
	VL7wxghg6nr37T5vTYPwocTuSxzFsyRhF1Mu0WmaHMK53gGC/m15iNUpgcfVj6vN
	hCgEQeuuRpkTMXLUd/C2o/r7UqXn7HGn6klRmLOpIxPbQcq+4zQP+9tHpfUQnbtP
	l+aZsI2nzpEYO0xCpJyDQiM8kWrU0IZKGfQ4Q0tBp/oinAsEtrUgZa4BDhlDB0zi
	yVEYwuopLwLouIXxjsf2Bl3AvuadFe9msP14r4OYjnwAL0D0PXV9dAEcN0+69p9w
	0AL7IlB8OwqFS2ArtaEsF7DrT21BAcCAzp4EREZptVIDTzUAzqJt49HAU/CPoFNf
	Ha5bDQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vr492-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so953356285a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650711; cv=none;
        d=google.com; s=arc-20260327;
        b=KTLUDGoXp94BsLV4DEeqeMW/JyWUdXilZuC6ykn8zt9dKMX1QuphfdC8rRn6hHg/mL
         w/ODDAyGE1/IFkEFFI3zGCinVhBz6cYmWwgrKJrg/Bxa5XUhovCMrVk5nJHOTmWLOmHy
         NHj4Tbp06K0UkcuxElf5tkMJ3sQ2EzadP3hyDMK/DIpRP1N732u/0vyIaIumy/izJBOi
         G1jKaXiMHg/UsHOWly33rJ0DF7Ic6uPcxzQXNbWs+qQNbQGxi9X8U4YI8OrZbk52vWm5
         WT4LIppPfs9BAlH/J3wFIz2HgzJI5HIqOAFv+idqrr8KuIt4TYpSYgmvNCT1tVfvZ6g+
         fuLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        fh=QjvtufYG2KDlSETzdFNEnWGMpUvy2bKOOXxod6f38Uc=;
        b=V1Bgsc/AnRHAE3B5aHfXv9TtlkE1f+CA/m85B+pHSho7BjEmf6ruxWhcPMCIkGAb3s
         DQjtld2o1++0kyfh4FiPizgaAOTl5D31hpqT+t2eK+EafmmJZP+te4WJc4BqGt0+u7QA
         u+bBi0xVHLgQjPsgrZeZsIsNN369A9EmYVJgijYMgRlvMXkIj1BYHDvuGGb3Rs79NsDH
         tswbvA/cECVrgJ9gPNL3YMOcgbuj2470l6Ed29wYvUFUSe3qLilz07B82P07OsIyGUMd
         29vFz3lIHNLp/4X9SaqdAggqbiDanI1+K/D+1c6B86702m+riYNwuwWCvbObVT9k9km8
         PP+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650711; x=1797255511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=he0epKpTl257Faj3Fjny8T5+/zx2vAGavSqpPddtKrCjiCsp8uMvDBGKShCUPDUWQp
         M4V5OVbIYOpxueU8r5UV8xdBkzDZJpcI+Epij0zaRoI+/fbdkhftC7L5FT5E+H0Au6bY
         G7DpSnbalGF1sEs5hr+JafEYx3Rwz+638qEnhB2Z+I98+hCqsGMclwKOuf03Osv20Bgr
         +GZXOoAzHNi3uxP/Y8yY6EKKAHoI9Ka2997kSTmAduAp5RKAExtUAfyTTZI+O5OSU23+
         dg+Ia/Tz1vJVrjTfTcd9ktn4OJ6ECHFGWrxXoyxtdlmNEDeDh91SKlsB29zj3H6tPlUg
         gXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650711; x=1797255511;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=NRMcUhWhf2XsS/Y3G4TG7kadv28hv1Vpzw8ThKFAfGYr0RzALGkPhf2EwLH0aat2mC
         QPLx78S845EaeI8nV34KdGONAhl67756odeTDjO81ajSbsYKzO9YL6PVjLShNimMHkXt
         rbh2msClv+rM15PrYnoWtMnVbiNFjquWrSBCvw2tBTcBjg6+vwyDSq6aj9/dQdhDOcw+
         minrXpM4HdDPmh0IwlEfiqxjvC8W+xT60TCN4fvgh5rqC/77OyP6lUS9VvPrRTKOfKLO
         Kx4DXZJ3gXtxh/V0/6TA+SL/iEVNdy8CiiTfyiLT/MLgNPQbeEBeInaa1t5Dgt1K+D+c
         EZlg==
X-Forwarded-Encrypted: i=1; AL+hErFOr4iogAy/VNQptzq5TkKQMekAS8Ls9u1vnYiC6p1K9WZ0wtDYfKMC2zMutOz3YkRFsGXHDSKaQUPY@vger.kernel.org
X-Gm-Message-State: APuU4Z87EfBvTqnqg/v3zE256eGTZX6lTLVgFufEuW4Ec7f4vREWBve9
	AF+xgIxivKPFOz0qae3qHFpgcP98rUSEgEGDGopEbr/H2OUwZHgieyeF73l+wsQGBkdtopwf4EA
	uXf4qiIGDPkEQjJa4nAlUkW51Dv88NQi9KlUKRIow/gzJjF2ppRr9MtG52B4950MCMKrOAozv7s
	6hPs28LMNP3+kCxTGiU29zxCHTgoyJQn9r/Ya2AOo=
X-Gm-Gg: AZFdTZcrINDY1RBNR+2NTaMy2TYEXD961+EYi6X/iM5Af4dz4AFXkSpuWsLvDec6gwV
	nhxXRndd58Hj9PMl+PfVaKpgADBVTs63NzEQ1olCZVGxlLNgZj+JPyzBMS7CifykWjmfDRrME62
	w8+Gbybc+/8TUFIeTW1ud+u3MzFxVfHDl0GWNDEQ444H/D5QalJ/XHm3r+/UNu67QISLphKK/YG
	EnF4K31JjyHjQyRV7ZQFjCuzjRl2Q0ubdaW8OleTJeov2qvHdz7j1MyY9XUYuJV8erG89gcAS0U
	rrRqMZnEzTeNZniBjT6cvCGDQM2F
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id af79cd13be357-94a826b6f25mr1538680285a.4.1796650711158;
        Mon, 07 Dec 2026 05:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id
 af79cd13be357-94a826b6f25mr1538675285a.4.1796650710372; Mon, 07 Dec 2026
 05:38:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com> <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:14:22 +0100
X-Gm-Features: Aa3M54qrOR_accVIeeVABygC93AGtsOH815XdWXWlkTZiLrYl3xv2pQNww1Npvk
Message-ID: <CAFEp6-3mJ3ROKdg+oTzu3sdhdH4MGJqTDs2kJUufV7sQgVXcZA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16b6d7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=zOaafFyWSaVUKtswz9wA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXxVkyA8cVHpIl
 H3OJqvSusqMwa9gTvV8iyqefaxnuhpryDTTtUdwIkgR90H959xHXAx3SC/ZGHsa575bHn05gNrg
 8g/i/RJLDUswkfEIEozKnbItlkHQ02n4RVUrWDvDCx4n/7w126QsJcaMgY9B1QYCxsAkLMu35PY
 TEtniAtFKKy41yR0kRWAzAnYAifyZwNwwAyZnfpbxGeGkHviyjrvmewSOFOeRYdIJVmyW+sU0l9
 tx66ScYu7+kaetjCxUCUOEc55/zWauoustq6yYIqxnQCJml/0flZArkU1xansNixShaWCTj/Fsf
 OBBdswrH0AKDPf6LtIq7p7/zOAz2xeKMB6MFFReXKa8lRR7RkFE7rFj0OSdNM678OIESYgcujMH
 a6/4/t1z1Ek7+gMgprA+HW6wHF0LSWI01Fysg0kgcIdwsKvD/8MmRiB99/i+RiIuXO2bd8XHzL0
 Q6OIZS90i2DHc5q7kKg==
X-Proofpoint-GUID: TeeWF4YyK_2wwZRlMPjIV1wKwwEwE23k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX88AUT14UGW/A
 hFRMBA2jO3XaK8jyd+n4NhLXrN4VSKl2NXb9wW69aNQ1EWE62cF8hTjJi6pi7QZDZ0WDrgjn9xP
 zCW1gMT5qEyYcuVqWYeTXnPRvl7eoRA=
X-Proofpoint-ORIG-GUID: TeeWF4YyK_2wwZRlMPjIV1wKwwEwE23k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070044

On Mon, Dec 7, 2026 at 2:18=E2=80=AFPM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..56011c3429d6 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
