Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029619;
	b=fXVE5zoSygGBERJnoSbtqFazfNwO9YvOaFRUsK3StJVrphaCsV0UH/gNkIJCqtC5qR2b
	 1fD1SY4xy76n2WMYW/1W+VmikR3n4QRXwKXeIm4as4Tlra4hLhg42sZk46I1tGV0j0+yU
	 k8VC23FDnLb8l2GwHZfE4RR6nHLUIOT4eVl9qhzXetOyQ6+JKvhakbUnKQCLR94EW5V0u
	 /dKkMj63U/ob0bxzSO4ZIyAD5js4zCM4npUq3jhz7zvib3MLPLRijFhs1Dykue5o2Dk7Q
	 /gU9TK+ubXJ81ia3S8ytrhcQkgYZROHEGFhP3e6DQ3tmqShDPyZkq7Y0uXv3dVMd6Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
	b=dq1TNTO3IRB8ou/eup0SOAXGo0SmM49BzgTgc6us1tc4227VkpKG2rSHfEfC/DaVQ6NU
	 Nmb1lY4GWg2wh4CeOwZE7iDWpHGMC2ig/64r+1KHf12UG2Zulb/+v1Sp6iHkKIvF+69lv
	 /D0tjiVnG4YSj8iu3qFESiLN1uzhwHbRj92KJfcOZsMJRxBh+gycx+qPuE4CqVcV/GEUB
	 awppkU0QswNBzZTc4CGuwDDF5YV36G6KpaMdQ5PQo6nN0+nnRHtbzafxTJr/LbxO2DXli
	 P3V2NbtIU/ql68faBXr9T86A6Q9xwY0rhrll1ytTejtrb3kI9xtyHljgApQTO65GXCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11429606A339
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11429606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUtS2039725
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=; b=NsCkghx6yXuImN+D
	mYkOPgjvulVOeAVnKOZEqW0hItLG7sQHvBtt2CJyPiL3xsPYVaKD2ZyNMsNmCNRF
	dh4WD6bDWp5eOrgowd4uxM/4UvXD+eaI+fnmq+dzOYFmH1ikxTiqSnj4uxqoS2+H
	Ki0k1X8GPVgoNv3hO/tcFCVdcqUWLFqrrsf/VId8zIW1c+psOxGC62/6D9IHZg+W
	GqW8Y4xWm9ECOMEyNhBqjwn2TK4E0vDC/1HZRAtRpYWZ3bsCpsLFi133dpL7Cwc2
	/Y1PexuAeOrBOptZG0EeyZ8PgFKzy2MXeB8E2WfD1lUNqtoo+1IPSuva7JGDs+Hh
	WYeeBA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurvn4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso1022321185a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029617; cv=none;
        d=google.com; s=arc-20260327;
        b=XBnbyXRpwyJucKez618vrhfMPhN4Xhz3Vl0esl+lbxEO5q2fuAPvXa9ruuDLVu9vcs
         yhetPd64j6RXSaVYwutLblB+CX3n0Zn6vB0OoRSnPWthI0LKbl3YeOOPosWx+UppKbgt
         77SPQAdSauZ42b5kapdx3CO7rykV+JMIvMvgfOYPXVGW1ZUOaAUkjG+FErsmB5Tga4tZ
         Ncn+jycdLBePEIWxgerYcT8CK2465XmKNex3QcCHQFW7in1NhJlq60ZpIPKMP7FxIkie
         RWnNXH9VaXmOMOMo1dYTmt9tkxwdAHxIZDaDjKxXMsiKvrqbX/yCi5RxYIs1cuUnY5mn
         urQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        fh=H2RNMqF8fTHlx6vuDrncNGGLTvHQZm1OPeXmo97o+Jk=;
        b=sfSjguA5pqqVvYmI/T4uwvMLbpgNNrUYcd2ZmSIlsVpqQOX7t3p/KWepcyb3jIehb6
         u2E1j8jncadywZ0CND5X0Elmk5YFuT+YwGjRWWOOyyhiDYGU9BO+xRVNpvv3/3W+Kbpz
         tSQO+BLJ0aDYsMKVWmjSzkhiteeZs6BephnEJsK1QGsR5wCdPngTV5DzXaMk8B/vwZhv
         Z0QLgtYXsOZDdwc48p7IIQdUoTyuOxsGulGd9rG2X15GjQbQ7zpnE5LKfdCFuaHDulwc
         rhY7XvRgC/zExptoqCsu2pSR5l1AZkOWbpqmqikUm44MRwjdaciLRtn0wge5UfxIYCB9
         Fflg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029617; x=1796634417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=HHtRXH0tQaoQ7ErLQIpi9BEgmXvw9kYH/hNOMzofsabpn026RAU2eAFoF/wbgmSexk
         1tJLaUCbBpgH0rv0WCCoEk235RQ9QTEFKRN9WWf23HSPBj2htdHHnQZAAEFpusVElePD
         Zjfg9oM0xsi6Rq7s/UskWRUSEVq64Hh1zHIRF5ofFjDL/hWVCfdZckrbEwHSN2DE43zt
         Za+u42H9D1mMIsSWocCoOd97KhFpyV2Vv3WJ154kQwqVRMUU76s1GflBURGGui95p/r8
         K+HbOFC+4NXGPKorYgspLYhSGbI+z6tJCLIxp4hKfyAkRwnh64Wd0WvKnJ3LvX713dhy
         E8xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029617; x=1796634417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=bZ4WnLJnWeoNQFwMJk6LgzfcwFhk6ufW2G0HhnxoLIbb3IyQ+Nt2as5X3DI2mjWm3x
         DMzDUDOLJs/ezfwtu9KLz/sFuSZ/kUkXx1ysIutMYMefv7eUOCKh2TKiW7oEuRs8B/bG
         u9stT+YXuWAK1SOlrKkGcQBJCaF+5dfOj2iiGzt3oYokA4WU+OqY1f4HzjDMwEIWb74a
         NoTa82RVBN94zsMavgj8go67xZcrXrvrc+9FuF6yCndfukxIbglLRcFc0bdan+L/ldUB
         Tejj8UDQjT02Sx56L+P4RuitX74KSynHAL6lmHELkr2//xS/fPByV/vMiZnaJs4ABRSj
         FqsQ==
X-Forwarded-Encrypted: i=1; AL+hErEXmtguDrCiDy/0OXiPMVHVfHJkDuQyC3FglK9u1iZqwpZM7PZ43o68vFt4+PvocXOnhjmlFQnrQ9fx@vger.kernel.org
X-Gm-Message-State: APuU4Z85L7+4XgYFIl+KIQikISiDnPZH0zXL4JClJQJt0v6QyvY/OH0C
	eTeAFiQfa6dMfaGAYdBzoqTZc0VtObOcVjEWEmsp+Bi2hdZB78CQLpA3V2w7vg85AEXgkTjhNYG
	70pttELmgQNdp8vqzGuajUQVbWIp1j6b4mkJY5UeCspLbJPCs+vsX5KytrpMN64JcAd5FEGjjYs
	98Dt4/HYc5IXMHZsaIMvrXAkIHnYDqYvLLBhY/IvI=
X-Gm-Gg: AZFdTZfpqOstST6RnNizQBue5xb3Ss7Q6beFsg4LdXcoJOArZqGexcPDCVU/kC2yE/t
	0koCP3VuhZLxUdHetDJoYCfrAHhk0+E6P8xQ90ym8woC7WMGz3fP1vdVP/II6k5y75Ts8BofCXp
	Drdf/M50WPwXaoBFb64yV5ojzlXgBTXiyxAUXLhIvdE4A6KZoLDss8en2A208GA41D8t9pkR+5I
	FJlPc/I2H2ST8gL+3d698vcsukG0kDiOSVsj8TF3YRc7EAttJT3rZUoHTFBFLEi1akaTE7c7/s4
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr2452268285a.11.1796029617184;
        Mon, 30 Nov 2026 01:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id
 af79cd13be357-94a0b4dba25mr2452264185a.11.1796029616674; Mon, 30 Nov 2026
 01:06:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org> <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
In-Reply-To: <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:06:45 +0100
X-Gm-Features: Aa3M54pgugCRi0M6adyfWJ7SSeic-X7DulQASaU7p5jsrWCIPYba_cGtk_xRMKo
Message-ID: <CAFEp6-1=VXwp3majSU9QAcwZMdb9qz7petTiVy1S9Fz-Jh6EUA@mail.gmail.com>
Subject: Re: [PATCH v8 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
To: bod@kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 3S6nfLo4kXNi2EzRdSmrVo7gQVeplw8r
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3cb2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=Bx0lL7UsNISbB2kDjBIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX4hVA38PmtjIp
 zdqQMWUOK7tFhKIyWKpoARrBbKPmbIqzulIomNAYZtSDGigmohtd7vv/AF2S/nqdYV+2+Qg7zBT
 z1Z7Q3EQI3qPTubHOK2zBzG7pqM4nrAIrsp096Yw8esc6xLGSjM4pgTKZ+s+TK39X17V5QEYpSg
 5+dJ87NYxIJ+TvACY1EtC0WTFtRHgOihPnEqrmw2EVOMFkVHyzyECInBdqrotYKcloOaZOnE4qw
 UJj2EiDGl5sc1Oln/YCXOUFaxpptu988Pxb0C4HFk0JOR8UB/jD3bnJM837q9xNoWowZ5Cs+yWi
 vF+cf5eX2LDAZmHKTo9/vPBXwBjKCqO1tQ6lAVgu/9zdUTZVSsdXQcUAqTke8IDF0NEDOzKtc0f
 vrUpmlTW9GWuz3gxAC0pQvfg50xdrQTyPNmqEJpT973euRk4P0HYLJOustLc3EmA6/9Ch1lkjGO
 OM0yXnJ5fO29EA3VwLQ==
X-Proofpoint-ORIG-GUID: 3S6nfLo4kXNi2EzRdSmrVo7gQVeplw8r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX4EELGP5K1/RU
 MMwceLk6Gq3ODYad9UXuPqvUEUcXETK3Do2jY5QFb+pl+0rOzKGpzo04A7RZ1QWCLaVBzKLFkkf
 7BMP1SN1KwFtGiFOaGY3rIvIR3v5MTk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300036

On Fri, Nov 27, 2026 at 3:27=E2=80=AFPM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> Add in two CCI buses.
>
> One bus has two CCI bus master pinouts:
> cci_i2c_sda0 =3D gpio101
> cci_i2c_scl0 =3D gpio102
>
> cci_i2c_sda1 =3D gpio103
> cci_i2c_scl1 =3D gpio104
>
> The second bus has two CCI bus master pinouts:
> cci_i2c_sda2 =3D gpio105
> cci_i2c_scl2 =3D gpio106
>
> aon_cci_i2c_sda3 =3D gpio235
> aon_cci_i2c_scl3 =3D gpio236
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 150 ++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 150 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 443c1a5c212d9..08ec53d01b802 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -5548,6 +5548,84 @@ videocc: clock-controller@aaf0000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac15000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac15000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci0_default>;
> +                       pinctrl-1 =3D <&cci0_sleep>;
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
> +               cci1: cci@ac16000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac16000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci1_default>;
> +                       pinctrl-1 =3D <&cci1_sleep>;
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
>                 camcc: clock-controller@ade0000 {
>                         compatible =3D "qcom,x1e80100-camcc";
>                         reg =3D <0x0 0x0ade0000 0x0 0x20000>;
> @@ -6145,6 +6223,78 @@ tlmm: pinctrl@f100000 {
>                         gpio-ranges =3D <&tlmm 0 0 239>;
>                         wakeup-parent =3D <&pdc>;
>
> +                       cci0_default: cci0-default-state {
> +                               cci0_i2c0_default: cci0-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;

It is preferable not to use internal I2C pull-ups. The board/design is
expected to provide the appropriate external pull-up resistors.

> +                               };
> +
> +                               cci0_i2c1_default: cci0-i2c1-default-pins=
 {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci0_sleep: cci0-sleep-state {
> +                               cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
> +                       cci1_default: cci1-default-state {
> +                               cci1_i2c0_default: cci1-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +
> +                               cci1_i2c1_default: cci1-i2c1-default-pins=
 {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci1_sleep: cci1-sleep-state {
> +                               cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
>                         edp0_hpd_default: edp0-hpd-default-state {
>                                 pins =3D "gpio119";
>                                 function =3D "edp0_hot";
>
> --
> 2.55.0
>
